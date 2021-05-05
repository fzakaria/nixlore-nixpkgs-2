From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Wed, 05 May 2021 22:10:38 +0000
Message-ID: <121839.c833080520@nixpkgs.nixlore.dev>
In-Reply-To: <121839@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#issuecomment-833080520
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the strong feeling that the remaining "false positives" are not really false positives.

They _are_ really broken and should be disabled. But since running this does not change hackage-packages.nix at all their builds were already disabled by hackage2nix for some (probably unrelated) reason.

By inspection I can‘t find a reason why hackage2nix disables them, but I think having them in this list is still informative telling us, that they are also disabled because of the broken dependency.
