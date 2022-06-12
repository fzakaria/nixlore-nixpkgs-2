From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] php: Drop PHP 7.4
Date: Sun, 12 Jun 2022 15:22:52 +0000
Message-ID: <174555.rc895193243@nixpkgs.nixlore.dev>
In-Reply-To: <174555.patch.d6ec38508d1f@nixpkgs.nixlore.dev>
References: <174555@nixpkgs.nixlore.dev> <174555.patch.d6ec38508d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174555#discussion_r895193243
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -1,7 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, nixosTests, which
>  , pcre2
>  , withPython3 ? true, python3, ncurses
> -, withPHP74 ? false, php74

Maybe this should have been replaced by `php81`, don't you think?
