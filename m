From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move out of firefox directory
Date: Thu, 17 Mar 2022 02:48:45 +0000
Message-ID: <160980.c1069979676@nixpkgs.nixlore.dev>
In-Reply-To: <160980@nixpkgs.nixlore.dev>
References: <160980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160980#issuecomment-1069979676
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for `rustc` etc. I expect they're mainly about the `version` attribute passed to `common.nix`. We already maintain some variants because of ESR (and thunderbird also follows ESR schedule). But I'm only guessing what librewolf does here.

This is a good point. `common.nix` already supports an ESR release which is almost certainly older than Librewolf. So far I've seen Librewolf lag by a matter of days, not weeks or months.
