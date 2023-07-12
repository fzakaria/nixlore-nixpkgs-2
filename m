From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolliedelayxt.lv2: init at unstable-2017-10-25
Date: Wed, 12 Jul 2023 00:50:56 +0000
Message-ID: <180997.rc1260432864@nixpkgs.nixlore.dev>
In-Reply-To: <180997.patch.847f05202c60@nixpkgs.nixlore.dev>
References: <180997@nixpkgs.nixlore.dev> <180997.patch.847f05202c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180997#discussion_r1260432864
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bolliedelayxt.lv2/default.nix b/pkgs/applications/audio/bolliedelayxt.lv2/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, lv2 }:
> +
> +stdenv.mkDerivation  rec {
> +  pname = "bolliedelayxt.lv2";
> +  version = "unstable 2017-11-02";

sorry we didn't catch this earlier, but this should follow the [package naming guidelines](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming):
```suggestion
  version = "unstable-2017-11-02";
```

all good otherwise.
