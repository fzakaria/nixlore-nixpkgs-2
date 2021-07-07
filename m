From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Wed, 07 Jul 2021 21:29:45 +0000
Message-ID: <129573.rc665718626@nixpkgs.nixlore.dev>
In-Reply-To: <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.patch.e88e934dbbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r665718626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +, pcsclite, readline, libsodium, hidapi
> +, rapidjson
> +, curl, sqlite
> +, CoreData, IOKit, PCSC
> +, trezorSupport ? true
> +,   libusb1  ? null
> +,   protobuf ? null
> +,   python3  ? null

```suggestion
, cmake, pkg-config
, boost, openssl, unbound
, pcsclite, readline, libsodium, hidapi
, rapidjson
, curl, sqlite
, CoreData, IOKit, PCSC
, trezorSupport ? true
, libusb1
, protobuf
, python3
```
