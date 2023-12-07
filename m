From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Thu, 07 Dec 2023 14:13:12 +0000
Message-ID: <179962.rc1419028340@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.3333c69390e2@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.3333c69390e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1419028340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -2,7 +2,6 @@
>  , stdenv
>  , buildPythonPackage
>  , fetchFromGitHub
> -, fetchpatch

That is now no longer used, please put it back.
