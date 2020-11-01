From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-mediate: remove broken
Date: Sun, 01 Nov 2020 11:19:45 +0000
Message-ID: <102243.c720072576@nixpkgs.nixlore.dev>
In-Reply-To: <102243@nixpkgs.nixlore.dev>
References: <102243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102243#issuecomment-720072576
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, this builds alright on x86-64-linux.  Thanks!

> Do you by chance know how backporting to 20.09 would work?

The release-20.09 branch doesn't get its Haskell packages updated automatically, so in addition to the change you have here currently, you'll also have to edit the derivation directly in `pkgs/development/haskell-modules/hackage-packages.nix` and remove `broken = true;`.

Feel free to send a PR with what you can figure out and ping me.  I'll let you know if there is anything else that needs to be done.
