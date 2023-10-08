From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Sun, 08 Oct 2023 10:08:31 +0000
Message-ID: <255640.rc1349666345@nixpkgs.nixlore.dev>
In-Reply-To: <255640.rc1349563802@nixpkgs.nixlore.dev>
References: <255640@nixpkgs.nixlore.dev> <255640.rc1349563802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255640#discussion_r1349666345
X-GitHub-Login: massix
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

Version 0.14.0 has some major bugs which lead to files corruption on the OneDrive itself (see [here](https://github.com/jstaf/onedriver/issues/350)), I decided to settle for version 0.13.0-2 which is more stable, I've been using this version for a while now without issues.
