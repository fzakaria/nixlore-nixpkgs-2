From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add isMachO helper function
Date: Sat, 18 Sep 2021 00:50:43 +0000
Message-ID: <138334.c922149812@nixpkgs.nixlore.dev>
In-Reply-To: <138334@nixpkgs.nixlore.dev>
References: <138334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138334#issuecomment-922149812
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Thanks for this fix! Although, ideally this bug should be fixed in Nix. `get-env.sh` just needs to escape characters outside of the `0x20..0x7F` byte range with `\u`: https://github.com/NixOS/nix/issues/5262#issuecomment-922145950.
