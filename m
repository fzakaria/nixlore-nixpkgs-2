From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapian, xapian-omega, python3Packages.xapian: 1.4.22 -> 1.4.24
Date: Fri, 10 Nov 2023 19:44:10 +0000
Message-ID: <249589.rc1389837870@nixpkgs.nixlore.dev>
In-Reply-To: <249589.patch.4e4e5e167d4e@nixpkgs.nixlore.dev>
References: <249589@nixpkgs.nixlore.dev> <249589.patch.4e4e5e167d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249589#discussion_r1389837870
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xapian/default.nix b/pkgs/development/libraries/xapian/default.nix
> @@ -28,8 +28,6 @@ let
>      doCheck = true;
>      env.AUTOMATED_TESTING = true; # https://trac.xapian.org/changeset/8be35f5e1/git
>  
> -    patches = lib.optionals stdenv.isDarwin [ ./skip-flaky-darwin-test.patch ];

The patch file needs to be deleted, right?
