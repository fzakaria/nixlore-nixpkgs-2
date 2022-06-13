From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] php: Drop PHP 7.4
Date: Mon, 13 Jun 2022 07:39:47 +0000
Message-ID: <174555.rc895415238@nixpkgs.nixlore.dev>
In-Reply-To: <174555.rc895193243@nixpkgs.nixlore.dev>
References: <174555@nixpkgs.nixlore.dev> <174555.rc895193243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174555#discussion_r895415238
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -1,7 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, nixosTests, which
>  , pcre2
>  , withPython3 ? true, python3, ncurses
> -, withPHP74 ? false, php74

Well, possibly, however I leave that up to the `unit` maintainers to decide what they want to support or not. I was just in there to not break evaluation :wink:
