From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Fri, 15 Dec 2023 21:08:05 +0000
Message-ID: <258261.rc1428486082@nixpkgs.nixlore.dev>
In-Reply-To: <258261.rc1428408643@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.rc1428408643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1428486082
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/translatelocally-models/default.nix b/pkgs/misc/translatelocally-models/default.nix

I'm not sure how to do that: the update script would need to actually build the package and postFetch phase to get the final output hash? Wouldn't this require generating temporary .nix packages?

Also, shouldn't store deduplication mitigate the size issue?
