From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Allow passing curl options with spaces
Date: Fri, 18 Mar 2022 06:46:09 +0000
Message-ID: <164662.c1072078080@nixpkgs.nixlore.dev>
In-Reply-To: <164662@nixpkgs.nixlore.dev>
References: <164662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164662#issuecomment-1072078080
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks correct. currently there seems to be only one derivation using a curlOpts list (factorio), and that shouldn't see changed behaviour. a number of others seems to use quotes incorrectly, like xlockmore: https://github.com/NixOS/nixpkgs/blob/6e3ee8957637a60f5072e33d78e05c0f65c54366/pkgs/misc/screensavers/xlockmore/default.nix#L11 this kind of misuse seems to be confined to user agents though.
