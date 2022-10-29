From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: patch afpd segfault
Date: Sat, 29 Oct 2022 14:32:19 +0000
Message-ID: <198453.c1295853919@nixpkgs.nixlore.dev>
In-Reply-To: <198453@nixpkgs.nixlore.dev>
References: <198453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198453#issuecomment-1295853919
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the patch is conflicting with the FreeBSD patch-set (#196933) added since 22.05 to unstable. I have only tested the change on 22.05 and wrongly assumed the patch-set is only applied on FreeBSD, which is in fact not supported by Nix. Perhaps the solution is to backport the FreeBSD patch-set to stable instead. I'll test the latest version of the package and will update the PR.
