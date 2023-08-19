From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 10:29:39 +0000
Message-ID: <249860.rc1299168827@nixpkgs.nixlore.dev>
In-Reply-To: <249860.patch.c75a68d030a2@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.patch.c75a68d030a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299168827
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5177,6 +5177,11 @@
>      githubId = 1583484;
>      name = "Andrey Golovizin";
>    };
> +  errnoh = {
> +    github = "errnoh";
> +    githubId = 373946;
> +    name = "Erno Hopearuoho";
> +  };

Put that in a seperate commit:

```
maintainers: add errnoh
```
