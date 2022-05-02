From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: add collection variant patch
Date: Mon, 02 May 2022 15:19:26 +0000
Message-ID: <170915.c1115026211@nixpkgs.nixlore.dev>
In-Reply-To: <170915@nixpkgs.nixlore.dev>
References: <170915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170915#issuecomment-1115026211
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try again now? Apparently a combination of cargoPatches and patches did the trick...

works now using `nixpkgs-review pr 170915`. I guess cargoPatches is only for the lock file? https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#building-a-crate-with-an-absent-or-out-of-date-cargolock-file-building-a-crate-with-an-absent-or-out-of-date-cargolock-file

Anyways, I can't seem to reproduce the upstream issue of the inability to play liked song, they play fine for me. But I guess it depends on your spotify account?

If this patch fixes things for you then LGTM, it's better if upstream would move to a newer rspotify version though... But for now this will do.
