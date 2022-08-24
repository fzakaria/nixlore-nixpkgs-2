From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: init at unstable-2022-06-05
Date: Wed, 24 Aug 2022 23:38:23 +0000
Message-ID: <186398.rc954382266@nixpkgs.nixlore.dev>
In-Reply-To: <186398.patch.8acd2a6a6c58@nixpkgs.nixlore.dev>
References: <186398@nixpkgs.nixlore.dev> <186398.patch.8acd2a6a6c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186398#discussion_r954382266
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, openssl
> +, mpv
> +, ffmpeg
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "dmlive";
> +  version = "unstable-2022-06-05";

new commits are available
