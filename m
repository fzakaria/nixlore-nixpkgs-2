From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rsskey: init at 0.2.0
Date: Tue, 09 Aug 2022 06:36:49 +0000
Message-ID: <185118.rc940951891@nixpkgs.nixlore.dev>
In-Reply-To: <185118.rc939434884@nixpkgs.nixlore.dev>
References: <185118@nixpkgs.nixlore.dev> <185118.rc939434884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185118#discussion_r940951891
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsskey/default.nix b/pkgs/development/python-modules/rsskey/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi
> +, feedparser, httpx, loca, markdownify, trio }:

Not my cup of tea but the dep list is short enough here so :shrug:
