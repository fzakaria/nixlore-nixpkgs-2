From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Fri, 07 Aug 2020 22:20:06 +0000
Message-ID: <94891.rc467310289@nixpkgs.nixlore.dev>
In-Reply-To: <94891.patch.04989d7f8b6b@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.patch.04989d7f8b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467310289
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3218,6 +3218,12 @@
> [...]
>      name = "Joris Guyonvarch";
>    };
> +  gvolpe = {
> +    email = "volpegabriel@gmail.com";
> +    github = "gvolpe";
> +    githubId = 443978;
> +    name = "Gabriel Volpe";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
