From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 04 Jan 2023 16:05:24 +0000
Message-ID: <201859.c1371118675@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1371118675
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> scons 4 has no sconsPackages. Also the [patchPhase](https://github.com/NixOS/nixpkgs/blob/159873ac61f622be94d4f58178acf7bb322ffe59/pkgs/applications/audio/nova-filters/default.nix#L15) should be replaced with postPatch while you change the package.

I looked at a few other packages mentioned in this PR that used scons, and they all used a patch from upstream or a PR or such.
Is there a way to make nova-filters use python3 without patching the source?
I don't speak python at all, you see.
