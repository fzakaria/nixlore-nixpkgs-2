From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teams: Adds Darwin
Date: Wed, 02 Feb 2022 05:23:44 +0000
Message-ID: <157006.rc797281346@nixpkgs.nixlore.dev>
In-Reply-To: <157006.patch.a703e91df1d7@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev> <157006.patch.a703e91df1d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006#discussion_r797281346
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -14,109 +14,150 @@
> [...]
> +
> +    sourceRoot = "Microsoft\ Teams.app";
> +    dontPatch = true;
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    installPhase = ''
> +      runHook preInstallPhase

```suggestion
      runHook preInstall
```
