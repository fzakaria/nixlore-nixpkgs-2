From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge-1_x: Remove older version of Deluge
Date: Thu, 19 Aug 2021 01:28:31 +0000
Message-ID: <134448.rc691710406@nixpkgs.nixlore.dev>
In-Reply-To: <134448.patch.780135ad5ce5@nixpkgs.nixlore.dev>
References: <134448@nixpkgs.nixlore.dev> <134448.patch.780135ad5ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134448#discussion_r691710406
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/deluge.nix b/nixos/tests/deluge.nix
> @@ -5,41 +5,6 @@ import ./make-test-python.nix ({ pkgs, ...} : {
> [...]
> -          localclient:a7bef72a890:10
> -          andrew:password:10
> -          user3:anotherpass:5
> -        '';
> -      };
> -    };
> -
>      simple2 = {

you could call that just "simple" now
```suggestion
    simple = {
```
