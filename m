From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rsskey: init at 0.2.0
Date: Fri, 05 Aug 2022 22:53:22 +0000
Message-ID: <185118.rc939434884@nixpkgs.nixlore.dev>
In-Reply-To: <185118.patch.d0e1ddccb7e9@nixpkgs.nixlore.dev>
References: <185118@nixpkgs.nixlore.dev> <185118.patch.d0e1ddccb7e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185118#discussion_r939434884
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsskey/default.nix b/pkgs/development/python-modules/rsskey/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi
> +, feedparser, httpx, loca, markdownify, trio }:

Personal preference: Please split the inputs into separate lines. This also applies for markdownify. This makes reviewing the git history via `git blame` much easier.
