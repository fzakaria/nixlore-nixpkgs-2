From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Mon, 25 Sep 2023 17:57:36 +0000
Message-ID: <256548.rc1336220951@nixpkgs.nixlore.dev>
In-Reply-To: <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev> <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#discussion_r1336220951
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15389,6 +15389,12 @@
>      githubId = 3958212;
>      name = "Tom Sorlie";
>    };
> +  schinmai-akamai = {
> +    email = "schinmai@akamai.com";
> +    github = "schinmai-akamai";
> +    gitubId = 70169773;

>  error: The option `lib.maintainers.schinmai-akamai.gitubId' does not exist. Definition values:
---
Looks like a spelling mistake, this should fix it!
```suggestion
    githubId = 70169773;
```
