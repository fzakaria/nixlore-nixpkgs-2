From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 12:56:47 +0000
Message-ID: <219155.rc1123056894@nixpkgs.nixlore.dev>
In-Reply-To: <219155.patch.52a479d024e6@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.patch.52a479d024e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123056894
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -24,6 +24,9 @@
>  , useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal
>  , systemdMinimal
>  , elogind
> +# needed until gobject-introspection cross-compiles

```suggestion
```
