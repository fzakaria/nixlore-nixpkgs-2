From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nodePackages: patch node2nix for npm v7+ and switch to building package set with current nodejs
Date: Wed, 28 Sep 2022 16:52:02 +0000
Message-ID: <193337.c1261186869@nixpkgs.nixlore.dev>
In-Reply-To: <193337@nixpkgs.nixlore.dev>
References: <193337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193337#issuecomment-1261186869
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There will absolutely be some failures to fix, feel free to update if you find anything odd, happy to help.

Thank you!

I noticed some of the aarch64-linux and -darwin builds failed on ofborg (I don't have a Mac) so I was actually looking through those logs now to see if something broke that shouldn't have

I will additionally watch Hydra for new failures in the next evaluation, in case I missed anything and can trace back any new failures to this PR
