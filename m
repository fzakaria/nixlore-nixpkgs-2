From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.typish: init at 1.9.3
Date: Sat, 06 Aug 2022 03:07:49 +0000
Message-ID: <167795.rc939472795@nixpkgs.nixlore.dev>
In-Reply-To: <167795.patch.ce8d6722f98d@nixpkgs.nixlore.dev>
References: <167795@nixpkgs.nixlore.dev> <167795.patch.ce8d6722f98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167795#discussion_r939472795
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4199,6 +4199,12 @@
> [...]
>      name = "Florian Pester";
>    };
> +  fmoda3 = {
> +    email = "fmoda3@mac.com";
> +    github = "fmoda3";
> +    githubId = 1746471;
> +    name = "Frank Moda III";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
