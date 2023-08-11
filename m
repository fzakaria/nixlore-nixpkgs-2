From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: stop using types.string
Date: Fri, 11 Aug 2023 19:17:30 +0000
Message-ID: <247937.c1675252617@nixpkgs.nixlore.dev>
In-Reply-To: <247937@nixpkgs.nixlore.dev>
References: <247937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247937#issuecomment-1675252617
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-channel` is above my pay grade, but if you have a flake you could upgrade to `master` fairly easily for a couple of days.

Maybe use `-I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz` for something even less reproducible than `nix-channel`?
