From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 09:43:30 +0000
Message-ID: <189543.c1236085460@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236085460
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that the fonts are ugly. For some reason, the Nix package has them way uglier than the Debian package. In Nix, labels in menu sometimes overlap. See the screenshots below: 

I was talking specifically about the "no" toolkit build looking worse than both Lucid and GTK builds (all from Nix).
Is the regression you're talking about a general problem with Emacs from Nixpkgs or is it specific to this PR?

> Also note that the version from this PR has an ugly scroll bar. In my config, I'm building Lucid Emacs with Xaw3d = pkgs.xorg.libXaw3d, which makes the scroll bars look like in Debian. This could be made the default.

I just tried this to check the closure size impact which is an increase of 7M. Considering we just saved ~124M by removing GTK this is a drop in the bucket.
