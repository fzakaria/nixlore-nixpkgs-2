From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various lua changes/cleanup
Date: Sat, 11 Sep 2021 22:48:04 +0000
Message-ID: <136615.rc706700459@nixpkgs.nixlore.dev>
In-Reply-To: <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
References: <136615@nixpkgs.nixlore.dev> <136615.patch.496b8abf789b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136615#discussion_r706700459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -1,19 +1,24 @@
>  { stdenv, fetchurl, lib, libidn, openssl, makeWrapper, fetchhg
> -, lua5, luasocket, luasec, luaexpat, luafilesystem, luabitop
> +, lua
>  , nixosTests
> -, withLibevent ? true, luaevent ? null
> +, withLibevent ? true
>  , withDBI ? true, luadbi ? null

```suggestion
, withDBI ? true, luadbi
```
