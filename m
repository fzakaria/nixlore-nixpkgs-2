From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix ar command path in GHC
Date: Mon, 25 Jan 2021 02:11:24 +0000
Message-ID: <110695.rc563428002@nixpkgs.nixlore.dev>
In-Reply-To: <110695.patch.03b152bd25b8@nixpkgs.nixlore.dev>
References: <110695@nixpkgs.nixlore.dev> <110695.patch.03b152bd25b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110695#discussion_r563428002
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/respect-ar-path.patch b/pkgs/development/compilers/ghc/respect-ar-path.patch
> @@ -0,0 +1,25 @@
> +diff -urd a/aclocal.m4 b/aclocal.m4

Generally we don't carry patches around in nixpkgs if we can avoid it.  Can you pull this from upstream with `fetchpatch`?
