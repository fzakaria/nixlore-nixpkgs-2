From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation: 2.0.1a -> 2.12.0.rp-dev
Date: Thu, 27 Jul 2023 16:57:57 +0000
Message-ID: <245067.rc1276571779@nixpkgs.nixlore.dev>
In-Reply-To: <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
References: <245067@nixpkgs.nixlore.dev> <245067.patch.3cd3df9d2baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245067#discussion_r1276571779
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/emulationstation/default.nix b/pkgs/applications/emulators/emulationstation/default.nix
> @@ -1,39 +1,80 @@
> [...]
> +, vlc
> +}:
>  
> +let
> +
> +  version = "2.11.2";
> +in
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
