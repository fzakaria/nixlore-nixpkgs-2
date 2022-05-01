From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: call toString within hasInfix
Date: Sun, 01 May 2022 13:31:14 +0000
Message-ID: <170090.c1114239858@nixpkgs.nixlore.dev>
In-Reply-To: <170090@nixpkgs.nixlore.dev>
References: <170090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170090#issuecomment-1114239858
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `"${x}"` is the right string coercion?
Nix has more variations on string coercion than I'd like, but it's finite.
