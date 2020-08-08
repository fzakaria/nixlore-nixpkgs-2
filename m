From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sat, 08 Aug 2020 18:50:29 +0000
Message-ID: <92782.rc467493418@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.a2c7bd3c7c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r467493418
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/mosquitto.nix b/pkgs/tools/system/netdata/mosquitto.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, c-ares, cmake, libwebsockets_3_2, openssl }:

Could you add some comment how does this differ from mosquitto 1.6.10 from nixpkgs and why it cannot be used?
