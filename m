From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong hash for libpam-fix-build-with-eglibc-2.16.patch
Date: Wed, 24 Jun 2020 23:09:53 +0000
Message-ID: <91434.c649119986@nixpkgs.nixlore.dev>
In-Reply-To: <91434@nixpkgs.nixlore.dev>
References: <91434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91434#issuecomment-649119986
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce by building `builtins.elemAt pkgsMusl.pam.patches 1`. How are you executing the build?

The result of `fetchpatch` is normalized, so the has of the resulting file will not match the hash of the downloaded file. `nix-prefetch-url` is consistent with `fetchurl`.
