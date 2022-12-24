From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sat, 24 Dec 2022 01:43:54 +0000
Message-ID: <206407.rc1056712481@nixpkgs.nixlore.dev>
In-Reply-To: <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1056712481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    };
> +    dontUnpack = true;
> +    dontInstall = true;
> +    useSdkAsRuntime = true;
> +    configurePhase = ''
> +         # Generate a NuGet.config file to make sure everything,
> +         # including things like <Sdk /> dependencies, is restored from the proper source

```suggestion
    # Generate a NuGet.config file to make sure everything,
    # including things like <Sdk /> dependencies, is restored from the proper source
```
