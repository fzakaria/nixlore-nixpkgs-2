From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horizon-eda: init at 1.2.1
Date: Fri, 09 Oct 2020 04:16:45 +0000
Message-ID: <99964.rc502180395@nixpkgs.nixlore.dev>
In-Reply-To: <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
References: <99964@nixpkgs.nixlore.dev> <99964.patch.6a4c1972a222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99964#discussion_r502180395
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, libzip
> +, opencascade
> +, pkgconfig
> +, podofo
> +, python3
> +, sqlite
> +, wrapGAppsHook
> +, zeromq }:

```suggestion
, zeromq
}:
```

Then we can add new lines without changing this line :)
