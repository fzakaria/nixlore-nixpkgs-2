From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: init 20211005.2.251ac7d
Date: Wed, 20 Oct 2021 07:43:59 +0000
Message-ID: <141264.rc732497953@nixpkgs.nixlore.dev>
In-Reply-To: <141264.rc732487525@nixpkgs.nixlore.dev>
References: <141264@nixpkgs.nixlore.dev> <141264.rc732487525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141264#discussion_r732497953
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/daemon.nix b/pkgs/applications/networking/instant-messengers/jami/daemon.nix
> @@ -0,0 +1,125 @@
> [...]
> +  };
> +
> +  jami-daemon = stdenv.mkDerivation rec {
> +    pname = "jami-daemon";
> +    inherit src;
> +    sourceRoot = "source/daemon";
> +
> +    version = "10.1.0";

> The daemon defines its version in the code so I use that.

What do you mean? I didn't see anywhere this attribute gets used.

> Does the version affect the update?

No. But it makes sense to me to use the same version for all of these packages.
