From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-desktop: add missing dependency xf86inputlibinput for mouse settings
Date: Wed, 15 Sep 2021 16:23:14 +0000
Message-ID: <137899.r755335708@nixpkgs.nixlore.dev>
In-Reply-To: <137899@nixpkgs.nixlore.dev>
References: <137899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137899#pullrequestreview-755335708
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `postPatch` is obsolete since it's included upstream.
https://github.com/NixOS/nixpkgs/blob/740fa4d15f494a9cabbdc49605280936beff710f/pkgs/desktops/plasma-5/plasma-desktop/default.nix#L40-L42

I think this PR (and the commit message) should be named `plasma-desktop: fix missing dependency xf86inputlibinput for mouse panel` or so.
The main issue fixed here is that missing xorg libinput causes the mouse module being skipped. Not about cmakeFlags or CXXFLAGS.
