From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Wed, 13 Oct 2021 11:16:22 +0000
Message-ID: <141480.rc727955219@nixpkgs.nixlore.dev>
In-Reply-To: <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r727955219
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +    src = fetchurl {
> +        url = "https://assets.nzyme.org/releases/nzyme-1.1.1.jar";
> +        sha256 = "1ygbblgqqwad389g2szabdacc218b4bvm240fk4l73x7w8halr9b";
> +    };
> +
> +    buildInputs = [ ];
> +    unpackPhase = "";

you can use dontUnpack to skip unpackPhase.
```suggestion
    dontUnpack = true;
```
