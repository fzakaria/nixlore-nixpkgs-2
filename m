From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: init at 0.7.1
Date: Mon, 10 May 2021 17:15:44 +0000
Message-ID: <122169.rc629533884@nixpkgs.nixlore.dev>
In-Reply-To: <122169.patch.c8eef2ab2173@nixpkgs.nixlore.dev>
References: <122169@nixpkgs.nixlore.dev> <122169.patch.c8eef2ab2173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122169#discussion_r629533884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +with rustPlatform;

```suggestion
```

please use the smallest scope possible.
