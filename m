From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Fri, 05 Feb 2021 09:01:36 +0000
Message-ID: <111985.rc570816187@nixpkgs.nixlore.dev>
In-Reply-To: <111985.patch.30eec30626bd@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev> <111985.patch.30eec30626bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985#discussion_r570816187
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch b/pkgs/development/haskell-modules/patches/readline-fix-for-cabal-3.patch
> @@ -0,0 +1,8 @@
> +--- a/Setup.hs	2021-02-04 14:01:09.557970245 +0100

In general we try not to carry around patches in nixpkgs if it is possible to fetch them from upstream.

Can you fetch this from upstream?
