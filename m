From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Sat, 27 May 2023 01:48:31 +0000
Message-ID: <233301.c1565144231@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1565144231
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideas for the future:

1. This split of sources, `28.nix` and macport.nix`, looks too antinatural to me. It should be better modularized, even because there are at least another interesting fork of Emacs, namely, [Commercial Emacs](https://github.com/commercial-emacs/commercial-emacs), that uses GitHub. Then we have three provenances: bitbucket, savannah and github.
2. It would be fun to include Emacs 29 beta!
3. My idea is to use the typical recurseIntoDerivation design pattern.
