From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sun, 30 Aug 2020 00:16:27 +0000
Message-ID: <96638.rc479703430@nixpkgs.nixlore.dev>
In-Reply-To: <96638.patch.0505439c8b2b@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev> <96638.patch.0505439c8b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#discussion_r479703430
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4310,6 +4310,12 @@
> [...]
>      name = "Kevin Cox";
>    };
> +  kfollesdal = {
> +    email = "kfollesdal@gmail.com";
> +    github = "kfollesdal";
> +    githubId = 546087;
> +    name = "Kristoffer K. Føllesdal";
> +  };

Please make this into a separate commit:
```
maintainers: add <name>
```
