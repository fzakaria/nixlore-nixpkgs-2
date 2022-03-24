From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: init at 1.9
Date: Thu, 24 Mar 2022 18:16:24 +0000
Message-ID: <163384.rc834598703@nixpkgs.nixlore.dev>
In-Reply-To: <163384.patch.dae89279bb21@nixpkgs.nixlore.dev>
References: <163384@nixpkgs.nixlore.dev> <163384.patch.dae89279bb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163384#discussion_r834598703
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -0,0 +1,41 @@
> +{ fetchFromGitHub, makeWrapper, stdenv, config, lib, gnugrep, gnused, curl
> +, openssl, mpv, aria2 }:

```suggestion
{ fetchFromGitHub
, makeWrapper
, stdenv
, lib
, gnugrep
, gnused
, curl
, openssl
, mpv
, aria2
}:
```

Formatting aside, removed unused `config` input. See previous comment regarding `stdenv` or `stdenvNoCC`.
