From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Mon, 21 Dec 2020 10:35:16 +0000
Message-ID: <107077.rc546630659@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc546377709@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc546377709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r546630659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5222,6 +5222,10 @@
>      githubId = 10626;
>      name = "Andreas Wagner";
>    };
> +  lrworth = {
> +    email = "luke@worth.id.au";
> +    name = "Luke Worth";

```suggestion
    name = "Luke Worth";
    github = "lrworth";
    githubId = 758855;
```

There is no reason to not add them because this is public information anyway.
