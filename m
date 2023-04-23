From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gio & haskellPackages.gtk Fixes
Date: Sun, 23 Apr 2023 11:43:47 +0000
Message-ID: <227690.c1519044676@nixpkgs.nixlore.dev>
In-Reply-To: <227690@nixpkgs.nixlore.dev>
References: <227690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227690#issuecomment-1519044676
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a way to fix gtk.

The usage of `doJailbreak` is scary though, but I haven't done cabal patching yet. If I do patch cabal, what would be the workflow, who should update hackage-packages.nix?

Also what do you think of the usage of `gtk = lib.foldr (a : b : a b) super.gtk [ ... ] `, I found it easier to write this way.
