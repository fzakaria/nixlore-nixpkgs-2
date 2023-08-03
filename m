From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.backports_*: remove
Date: Thu, 03 Aug 2023 15:26:27 +0000
Message-ID: <245894.c1664193062@nixpkgs.nixlore.dev>
In-Reply-To: <245894@nixpkgs.nixlore.dev>
References: <245894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245894#issuecomment-1664193062
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe for now we should mark python2 as broken? Also, there is a new PR #246976 to re-introduce the missing dep for python2.

My build of python2 is only for the [gimp plugin ecosystem](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/graphics/gimp/plugins), which still heavily relies on it. I am okay with dropping python2 support, but then I will have to switch to flatpak or appimage for gimp :scream:
