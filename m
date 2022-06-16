From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feh: Manpage unavailable
Date: Thu, 16 Jun 2022 12:55:13 +0000
Message-ID: <142671.c1157627965@nixpkgs.nixlore.dev>
In-Reply-To: <142671@nixpkgs.nixlore.dev>
References: <142671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142671#issuecomment-1157627965
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that separation of `man` and `out` is a very good thing -- you get only what you want.
Probably solution to UX issue would be to have `nix-shell -A foo` to implicitly add all (or configurable list?) of other outputs to the list.
