From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvori: init at 210412
Date: Fri, 18 Jun 2021 16:44:53 +0000
Message-ID: <127373.rc654563676@nixpkgs.nixlore.dev>
In-Reply-To: <127373.patch.4ba0878b3cb4@nixpkgs.nixlore.dev>
References: <127373@nixpkgs.nixlore.dev> <127373.patch.4ba0878b3cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127373#discussion_r654563676
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvori/default.nix b/pkgs/development/libraries/libvori/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libvori";
> +  version = "210412";
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  # Original server is misconfigured and messes up the file compression.

The original download location seems to work for me: `https://brehm-research.de/files/libvori-210412.tar.gz`
