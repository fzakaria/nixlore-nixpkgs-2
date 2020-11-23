From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnunet 0.14.0
Date: Mon, 23 Nov 2020 22:55:40 +0000
Message-ID: <103896.rc529049227@nixpkgs.nixlore.dev>
In-Reply-To: <103896.patch.ea81dc5feb78@nixpkgs.nixlore.dev>
References: <103896@nixpkgs.nixlore.dev> <103896.patch.ea81dc5feb78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103896#discussion_r529049227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/gnunet/gtk.nix b/pkgs/applications/networking/p2p/gnunet/gtk.nix
> @@ -31,10 +33,14 @@ stdenv.mkDerivation rec {
>      gtk3
>      libextractor
>      libgcrypt
> +    libqrencode

```suggestion
    qrencode
```

Don't use aliases internally.
