From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-manager: 2.1.2 -> 2.2.2
Date: Wed, 26 Jul 2023 05:53:26 +0000
Message-ID: <245442.rc1274408064@nixpkgs.nixlore.dev>
In-Reply-To: <245442.patch.8d6e88d6656f@nixpkgs.nixlore.dev>
References: <245442@nixpkgs.nixlore.dev> <245442.patch.8d6e88d6656f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245442#discussion_r1274408064
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
> @@ -7,38 +7,49 @@
> [...]
> +    updateScript = ./update.sh;
> +    tests.version = testers.testVersion {
> +      package = git-credential-manager;
> +    };
> +  };
>  
>    meta = with lib; {
>      description = "Secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services.";

```suggestion
    description = "A secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services";
```
since we are already updating the package we can also fix the description so it fit's contributing.md
