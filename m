From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauray: init at 1.0.1
Date: Mon, 07 Nov 2022 15:42:37 +0000
Message-ID: <196855.rc1015580210@nixpkgs.nixlore.dev>
In-Reply-To: <196855.rc1015454799@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev> <196855.rc1015454799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855#discussion_r1015580210
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "vga-group";
> +    repo = "tauray";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-Q3Dv96iptDvmBp9mIVSYzb7EnIzD1kFejwrFuc1HqdU=";
> +    fetchSubmodules = true;

How would I go about fetching only the ones that aren't in nixpkgs? Some of them also break compatibility frequently so they need to be pinned to specific versions according to upstream.
