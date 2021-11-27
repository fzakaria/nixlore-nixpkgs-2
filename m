From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a libretro maintainers team?
Date: Sat, 27 Nov 2021 14:22:56 +0000
Message-ID: <146402.c980635541@nixpkgs.nixlore.dev>
In-Reply-To: <146402@nixpkgs.nixlore.dev>
References: <146402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146402#issuecomment-980635541
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last time I looked at retroarch I gave up using it with Nix since upstream (handling of and use of) retroach.cfg is a mess. I said to myself, that must be fixed upstream. After that we can improve the Nix expr. (I currently use the flatpak.) I'm happy to see interest here though!

Can you explain or give some examples why handling and use of `retroarch.cfg` is a mess? I am interested in creating a RetroArch module to generate `retroarch.cfg` soon™, and on https://github.com/NixOS/nixpkgs/pull/146714 I patched the RetroArch source code to make some configurations immutable (so they always load their defaults). This seems to fix the most issues I found in our old RetroArch derivation, but I may be missing something.
