From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solaar: 1.0.2 -> 1.0.5
Date: Mon, 10 May 2021 09:36:13 +0000
Message-ID: <122424.rc629214040@nixpkgs.nixlore.dev>
In-Reply-To: <122424.rc629212083@nixpkgs.nixlore.dev>
References: <122424@nixpkgs.nixlore.dev> <122424.rc629212083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122424#discussion_r629214040
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ltunify/default.nix b/pkgs/tools/misc/ltunify/default.nix
> @@ -1,17 +1,17 @@
>  { lib, stdenv, fetchFromGitHub }:

In principle, yes. These are however 2 tiny but related packages and in case we need to revert anything, it's in a separate commit.
