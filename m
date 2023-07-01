From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: disable multiArch by default
Date: Sat, 01 Jul 2023 20:38:40 +0000
Message-ID: <240860.rc1248970448@nixpkgs.nixlore.dev>
In-Reply-To: <240860.patch.c4025e244bce@nixpkgs.nixlore.dev>
References: <240860@nixpkgs.nixlore.dev> <240860.patch.c4025e244bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240860#discussion_r1248970448
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -9,6 +9,9 @@ buildFHSEnv {
>  
>    runScript = "heroic";
>  
> +  # Many WINE games need 32bit

```suggestion
  # Many Wine and native games need 32-bit libraries.
```
