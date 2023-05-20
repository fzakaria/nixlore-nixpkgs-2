From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomq: 0.16.3 -> 0.18.2
Date: Sat, 20 May 2023 16:29:16 +0000
Message-ID: <232475.rc1199632081@nixpkgs.nixlore.dev>
In-Reply-To: <232475.patch.91d415a123b1@nixpkgs.nixlore.dev>
References: <232475@nixpkgs.nixlore.dev> <232475.patch.91d415a123b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232475#discussion_r1199632081
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/nanomq/default.nix b/pkgs/servers/mqtt/nanomq/default.nix
> @@ -1,25 +1,65 @@
> [...]
> +
> +    nativeBuildInputs = [ cmake ninja flex bison ];
> +  };
> +
> +in stdenv.mkDerivation (finalAttrs: {
>    pname = "nanomq";
> -  version = "0.16.3";
> +  version = "0.18.1";

0.18.2 is out meanwhile.
