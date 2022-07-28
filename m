From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs/doc: remove unused `unfree.xml`
Date: Thu, 28 Jul 2022 14:53:22 +0000
Message-ID: <183353.rc932334125@nixpkgs.nixlore.dev>
In-Reply-To: <183353.patch.0dd7792b4cdf@nixpkgs.nixlore.dev>
References: <183353@nixpkgs.nixlore.dev> <183353.patch.0dd7792b4cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183353#discussion_r932334125
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -77,6 +77,8 @@ The difference between a package being unsupported on some system and being brok
>  
>  ## Installing unfree packages {#sec-allow-unfree}
>  
> +All users of Nixpkgs are free software users, and many users (and developers) of Nixpkgs want to limit and tightly control their exposure to unfree software. At the same time, many users need (or want) to run some specific pieces of proprietary software. Nixpkgs includes some expressions for unfree software packages. By default unfree software cannot be installed and doesn’t show up in searches.

Please break lines at sentence boundaries for better editability.

```suggestion
All users of Nixpkgs are free software users, and many users (and developers) of Nixpkgs want to limit and tightly control their exposure to unfree software.
At the same time, many users need (or want) to run some specific pieces of proprietary software.
Nixpkgs includes some expressions for unfree software packages.
By default unfree software cannot be installed and doesn’t show up in searches.
```
