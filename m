From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] perl: 5.32.1 -> 5.34.0
Date: Wed, 16 Jun 2021 15:16:09 +0000
Message-ID: <126962.rc652791815@nixpkgs.nixlore.dev>
In-Reply-To: <126962.rc652247683@nixpkgs.nixlore.dev>
References: <126962@nixpkgs.nixlore.dev> <126962.rc652247683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126962#discussion_r652791815
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -37,15 +37,11 @@ let
>      patches =
>        [
>          # Do not look in /usr etc. for dependencies.
> -        (if (versionOlder version "5.31.1") then ./no-sys-dirs-5.29.patch

Thx! Forgot to remove the files as well. Fixed.
