From: "uipoet" <uipoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: fix libdir pointing to bindir, little format
Date: Mon, 11 Jul 2022 18:28:34 +0000
Message-ID: <180164.c1180730185@nixpkgs.nixlore.dev>
In-Reply-To: <180164@nixpkgs.nixlore.dev>
References: <180164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180164#issuecomment-1180730185
X-GitHub-Login: uipoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: This change did eventually land in `unstable` and I confirm it fixes the issue for me as well. Gratitude!

@SuperSandro2000  Should this merge immediately show up in the `unstable` channel? I upgraded my system (pinned to unstable) and adding a Canon printer still has the error `Idle - "File "/nix/store/bn9r673jwla4rx7g5213h27rhqr4jqjs-cups-progs/lib/cups/filter/rastertoufr2" not available: No such file or directory"`. Listing this filter directory has several other filters, but not the one in question.
