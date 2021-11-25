From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: 4.0.5 -> 4.1
Date: Thu, 25 Nov 2021 02:33:56 +0000
Message-ID: <147247.rc756531236@nixpkgs.nixlore.dev>
In-Reply-To: <147247.patch.ee718148c8d8@nixpkgs.nixlore.dev>
References: <147247@nixpkgs.nixlore.dev> <147247.patch.ee718148c8d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147247#discussion_r756531236
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacious/default.nix b/pkgs/applications/audio/audacious/default.nix
> @@ -36,6 +36,8 @@ mkDerivation rec {
>      libopenmpt
>    ];
>  
> +  configureFlags = [ "--disable-gtk" ];
> +
>    # Here we build both audacious and audacious-plugins in one
>    # derivations, since they really expect to be in the same prefix.

```suggestion
  # derivation, since they really expect to be in the same prefix.
```
