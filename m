From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-for-linux: 1.3.2 -> 1.3.8
Date: Thu, 31 Aug 2023 19:36:41 +0000
Message-ID: <251137.rc1312136073@nixpkgs.nixlore.dev>
In-Reply-To: <251137.patch.126992bb33f9@nixpkgs.nixlore.dev>
References: <251137@nixpkgs.nixlore.dev> <251137.patch.126992bb33f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251137#discussion_r1312136073
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -13,17 +13,19 @@
> [...]
>  , alsa-utils
>  , which
> +, testers
> +, teams-for-linux
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```

Can you still take out this `rec`? Otherwise this looks great now, thank you!
