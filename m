From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocketbase: init at 0.4.2
Date: Fri, 19 Aug 2022 14:44:56 +0000
Message-ID: <187024.rc950271914@nixpkgs.nixlore.dev>
In-Reply-To: <187024.rc950190238@nixpkgs.nixlore.dev>
References: <187024@nixpkgs.nixlore.dev> <187024.rc950190238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187024#discussion_r950271914
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/pocketbase/default.nix b/pkgs/development/web/pocketbase/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # This is the released subpackage from upstream repo
> +  subPackages = [ "examples/base" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"

Oh if there are from the upstream build instructions then you could just add a comment with a link to it :)
