From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lint-staged: init at 13.0.3
Date: Wed, 16 Nov 2022 21:04:28 +0000
Message-ID: <201549.rc1024505822@nixpkgs.nixlore.dev>
In-Reply-To: <201549.patch.bfeb5c1a7d09@nixpkgs.nixlore.dev>
References: <201549@nixpkgs.nixlore.dev> <201549.patch.bfeb5c1a7d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549#discussion_r1024505822
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9322,6 +9322,16 @@
> [...]
>    };
> +  montchr = {
> +    name = "Chris Montgomery";
> +    email = "chris@cdom.io";
> +    github = "montchr";
> +    githubId = 1757914;
> +    keys = [{
> +      longkeyid = "rsa4096/0x135EEDD0F71934F3";

Ofborg complained here. Please remove this line.
