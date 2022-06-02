From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lexicon: 3.9.4 -> 3.11.2
Date: Thu, 02 Jun 2022 14:42:02 +0000
Message-ID: <175939.rc888034392@nixpkgs.nixlore.dev>
In-Reply-To: <175939.patch.9a29237a78d0@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev> <175939.patch.9a29237a78d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939#discussion_r888034392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
> @@ -1,60 +1,27 @@
> [...]
> -  disabledTestPaths = [
> -    # Tests require network access
> -    "lexicon/tests/providers/test_auto.py"
> -  ];
> -
> -  pythonImportsCheck = [
> -    "lexicon"
> -  ];

Removing testing is also a really bad idea and generally causes a package to rot over time and silently break.
