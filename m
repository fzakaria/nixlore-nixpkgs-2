From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] libtomcrypt: fix CVE-2019-17362 (security, backport)
Date: Mon, 29 Jun 2020 11:46:06 +0000
Message-ID: <91522.c651062727@nixpkgs.nixlore.dev>
In-Reply-To: <91522@nixpkgs.nixlore.dev>
References: <91522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91522#issuecomment-651062727
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `bitkeeper` is [marked as broken](https://github.com/NixOS/nixpkgs/blob/c5299e9d5bb18f1ebd817e0a4767103b9935f0ee/pkgs/applications/version-management/bitkeeper/default.nix#L54)

Yes also doesn't compile before the commit, so this PR does not regress it.
