From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer-latest: 2.4.58.3 -> 2.4.58.5
Date: Sun, 09 Apr 2023 17:32:14 +0000
Message-ID: <195185.rc1161317688@nixpkgs.nixlore.dev>
In-Reply-To: <195185.patch.8c483c5748c3@nixpkgs.nixlore.dev>
References: <195185@nixpkgs.nixlore.dev> <195185.patch.8c483c5748c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195185#discussion_r1161317688
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -1,4 +1,4 @@
> -{ lib, fetchFromGitHub, fetchpatch, makeDesktopItem, prusa-slicer }:
> +{ lib, fetchFromGitHub, fetchpatch, makeDesktopItem, prusa-slicer, wxGTK31-gtk3, libspnav }:

```suggestion
{ lib, fetchFromGitHub, fetchpatch, makeDesktopItem, prusa-slicer, libspnav }:
```
This should be enough to fix the eval issues
