From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bibata cursors update
Date: Wed, 08 Dec 2021 00:47:06 +0000
Message-ID: <149496.rc764468255@nixpkgs.nixlore.dev>
In-Reply-To: <149496.patch.5c647de65fa8@nixpkgs.nixlore.dev>
References: <149496@nixpkgs.nixlore.dev> <149496.patch.5c647de65fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149496#discussion_r764468255
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -278,6 +278,12 @@
>      githubId = 1250775;
>      name = "Adolfo E. García Castro";
>    };
> +  AdsonCicilioti = {
> +    name = "Adson Cicilioti";
> +    email = "adson.cicilioti@live.com";
> +    github = "AdsonCicilioti";
> +    githubId = 6278398;

Looks fine.

```
$ curl -Ssq https://api.github.com/users/AdsonCicilioti | jq .id                                                     nix-shell
6278398
```
