From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Sat, 07 Oct 2023 19:15:22 +0000
Message-ID: <255640.rc1349563802@nixpkgs.nixlore.dev>
In-Reply-To: <255640.patch.82284b1600ab@nixpkgs.nixlore.dev>
References: <255640@nixpkgs.nixlore.dev> <255640.patch.82284b1600ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255640#discussion_r1349563802
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onedriver/default.nix b/pkgs/applications/networking/onedriver/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, glib
> +, fuse
> +, installShellFiles
> +}:
> +
> +buildGoModule rec {
> +  pname = "onedriver";
> +  version = "0.13.0-2";

[v0.14.0](https://github.com/jstaf/onedriver/releases/tag/v0.14.0) is out. It makes sense to package this directly.
