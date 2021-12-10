From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs with nativecomp fails to build
Date: Fri, 10 Dec 2021 19:06:21 +0000
Message-ID: <150085.c991223704@nixpkgs.nixlore.dev>
In-Reply-To: <150085@nixpkgs.nixlore.dev>
References: <150085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150085#issuecomment-991223704
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use the emacs package from nixpkgs, I had a cursory look at the nix file now and I think only Emacs 27 is supported there. It seems that native compilation handling was added in preparation for these changes but it's not actually usable yet.

You can use the nix-community emacs overlay to install a newer version though (https://github.com/nix-community/emacs-overlay). This is what I've been using for a while, that overlay provides a package `emacsUnstableGcc` which is the Emacs 28 pre-release with native compilation enabled.
