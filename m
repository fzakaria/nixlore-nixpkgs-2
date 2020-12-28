From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Mon, 28 Dec 2020 12:56:59 +0000
Message-ID: <98915.c751703694@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-751703694
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this to latest staging and pushed again.

The only conflict was the addition of the `# Backport a fix for ctypes.util.find_library.` patch in `pkgs/development/interpreters/python/cpython/default.nix` in staging, which was causing git to not find the exact place to add the patches introduced here.
