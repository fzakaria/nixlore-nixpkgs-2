From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 10.23.0 -> 10.23.1, 12.20.0 -> 12.20.1, 14.15.3 -> 14.15.4, 15.5.0 -> 15.5.1
Date: Tue, 12 Jan 2021 08:08:43 +0000
Message-ID: <108542.c758483402@nixpkgs.nixlore.dev>
In-Reply-To: <108542@nixpkgs.nixlore.dev>
References: <108542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108542#issuecomment-758483402
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Any suggestions on how to backport this? Should we bump `release-20.09` to the latest versions?

I don't see any fixes by upstream ontop of e.g. `10.22.1` and manually patching the mentioned CVEs might get hairy.
