From: "hsyl20" <hsyl20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Thu, 15 Aug 2024 09:11:09 +0000
Message-ID: <212716.c2290942272@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-2290942272
X-GitHub-Login: hsyl20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the developer of the `haskus-utils-variant` package used by `ghcup`.

- The issue in the original post (doctest failures) have been fixed: now we don't run the doctests when we run the testsuite; we need to run the doctests explicitly (it's done on CI).
- The [second issue](https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-2186913092) "Pattern synonyms do not support linear fields" has been fixed too.

Using the 3.5 release should fix your issues. Don't hesitate to open a ticket if there are other issues.
