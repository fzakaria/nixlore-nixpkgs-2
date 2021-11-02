From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itm: init at 0.3.1
Date: Tue, 02 Nov 2021 23:17:30 +0000
Message-ID: <143750.rc741526087@nixpkgs.nixlore.dev>
In-Reply-To: <143750.rc741525805@nixpkgs.nixlore.dev>
References: <143750@nixpkgs.nixlore.dev> <143750.rc741525805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143750#discussion_r741526087
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2587,6 +2587,12 @@
> [...]
>      name = "David Kleuker";
>    };
> +  davidarmstronglewis = {
> +    email = "davidlewis@mac.com";
> +    github = "davidarmstronglewis";
> +    githubId = 6754950;
> +    name = "David Armstrong Lewis";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
