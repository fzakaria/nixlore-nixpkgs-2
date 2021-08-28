From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: fix infinite recursion on concatStringsSep fallback
Date: Sat, 28 Aug 2021 06:37:11 +0000
Message-ID: <135843.r740994159@nixpkgs.nixlore.dev>
In-Reply-To: <135843@nixpkgs.nixlore.dev>
References: <135843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135843#pullrequestreview-740994159
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A quick test of the fallback expr on the repl shows the same behavior. Note that this change is unnoticed by the vast vast majority of users because Nixpkgs itself does not support such old Nix versions: https://github.com/NixOS/nixpkgs/blob/master/default.nix
This could be argued to put undue load on the maintainers, but otoh, scrutiny doesn't need to be as close when very few users are affected.

Reviewed-by: roberth <roberth@users.noreply.github.com>
