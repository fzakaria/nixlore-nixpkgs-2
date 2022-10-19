From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paho-mqtt-c: init at 1.3.11, paho-mqtt-cpp: init at 1.2.0
Date: Wed, 19 Oct 2022 21:25:34 +0000
Message-ID: <194375.rc999947948@nixpkgs.nixlore.dev>
In-Reply-To: <194375.patch.042138b3462b@nixpkgs.nixlore.dev>
References: <194375@nixpkgs.nixlore.dev> <194375.patch.042138b3462b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194375#discussion_r999947948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/paho-mqtt-c/default.nix b/pkgs/development/libraries/paho-mqtt-c/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, openssl, makeWrapper }:

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake, openssl }:
```
