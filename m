From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix segfaults on ppc64
Date: Sun, 27 Sep 2020 02:18:20 +0000
Message-ID: <98822.c699574101@nixpkgs.nixlore.dev>
In-Reply-To: <98822@nixpkgs.nixlore.dev>
References: <98822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98822#issuecomment-699574101
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to what I believe is a more correct approach, since this is not actually an issue with nix. Since the bugfix in question applies cleanly to a large range of boost versions, I'm backporting the patch so that any other packages (not just nix) using older boost versions will also get the required fix. Again, this only applies to ppc64, so should not cause any rebuilds.
