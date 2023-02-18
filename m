From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transmission: patch to load legacy openssl provider
Date: Sat, 18 Feb 2023 13:50:31 +0000
Message-ID: <216953.c1435673601@nixpkgs.nixlore.dev>
In-Reply-To: <216953@nixpkgs.nixlore.dev>
References: <216953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216953#issuecomment-1435673601
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

I ran `nix shell '.#transmission' '.#transmission-qt' --command transmission-qt` both on master and on this PR's branch. I confirm adding a torrent file with master's version segfaults while it doesn't anymore with this PR. I tried a few times back and forth between the two branches to make sure the apparent fix wasn't because of some kind of state saved by transmission.
