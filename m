From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Fri, 11 Mar 2022 01:06:09 +0000
Message-ID: <163443.c1064669288@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#issuecomment-1064669288
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, thanks. I was confused for a moment because I thought runtime dependencies only required having a textual occurrence of the hash in the output, but then I remembered that you need a build dependency in order to have a runtime dependency (and I actually [use](https://github.com/ncfavier/config/blob/e3b6630ecc51850c9a8d2774b7bf2746487df583/flake.nix#L57-L63) this fact in my config to remove references from an ISO image to the store paths embedded in it).
