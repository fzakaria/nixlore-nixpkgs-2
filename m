From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix duti on macOS Big Sur
Date: Wed, 30 Dec 2020 01:30:54 +0000
Message-ID: <107924.rc549906190@nixpkgs.nixlore.dev>
In-Reply-To: <107924.patch.dcbbbcdb057a@nixpkgs.nixlore.dev>
References: <107924@nixpkgs.nixlore.dev> <107924.patch.dcbbbcdb057a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107924#discussion_r549906190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/duti/default.nix b/pkgs/os-specific/darwin/duti/default.nix
> @@ -2,16 +2,24 @@
> [...]
> -    rev = "7dbcae86f99fedef5a6c4311f032a0f1ca0539cc";
> -    sha256 = "1z9sa0yk87vs57d5338y6lvm1v1vvynxb7dy1x5aqzkcr0imhljl";
> +    rev = "fe3d3dc411bcea6af7a8cbe53c0e08ed5ecacdb2";
> +    sha256 = "1pg4i6ghpib2gy1sqpml7dbnhr1vbr43fs2pqkd09i4w3nmgpic9";
>    };
> +
>    nativeBuildInputs = [autoreconfHook];
>    buildInputs = [darwin.apple_sdk.frameworks.ApplicationServices];

The darwin input should probably be removed.
