From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Sun, 24 Sep 2023 05:27:07 +0000
Message-ID: <256548.rc1335125633@nixpkgs.nixlore.dev>
In-Reply-To: <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev> <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#discussion_r1335125633
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15341,6 +15341,12 @@
>      githubId = 3958212;
>      name = "Tom Sorlie";
>    };
> +  schinmai-akamai = {
> +    email = "schinmai@akamai.com";
> +    github = "schinmai-akamai";
> +    gitubId = 70169773;
> +    name = "Tarun Chinmai Sekar"

Seems like you missed a semicolon here, maybe this will fix the `Check that maintainer list is sorted` step:
```suggestion
    name = "Tarun Chinmai Sekar";
```
