From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 19:13:14 +0000
Message-ID: <231065.rc1369164030@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.30dccceab1b8@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.30dccceab1b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369164030
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fastnetmon-advanced/default.nix b/pkgs/servers/fastnetmon-advanced/default.nix
> @@ -2,11 +2,11 @@
> [...]
> -  version = "2.0.350";
> +  version = "2.0.351";
>  
>    src = fetchurl {
>      url = "https://repo.fastnetmon.com/fastnetmon_ubuntu_jammy/pool/fastnetmon/f/fastnetmon/fastnetmon_${version}_amd64.deb";
> -    hash = "sha256-rd0xdpENsdH8jOoUkQHW8/fXE4zEjQemFT4Q2tXjtT8=";
> +    hash = "sha256-gLR4Z5VZyyt6CmoWcqDT75o50KyEJsfsx67Sqpiwh04=";
>    };

you can add `passthru.tests` to the package since this pr introduces one
