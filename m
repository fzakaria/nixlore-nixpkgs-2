From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor pianoteq.
Date: Mon, 25 Sep 2023 09:09:14 +0000
Message-ID: <256927.c1733233979@nixpkgs.nixlore.dev>
In-Reply-To: <256927@nixpkgs.nixlore.dev>
References: <256927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256927#issuecomment-1733233979
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, no. If your entire configuration.nix is stored in /nix/store (and it is), this will be too. I can imagine making a kind of /secrets directory, having the credentials in a file there, and then setting nix.settings.extra-sandbox-paths to include that directory. But this is just a world of pain to manage.
> As far as I gather, none of those work from inside nixpkgs. I.e. building a nixpkgs package using those isn't advisable.

Yeah secrets management is a pain in NixOS. 
Like I said I just copied that environment variable thing from [fetchFromGitHub](https://github.com/NixOS/nixpkgs/blob/f3719756b550113c1acbbab00c89a56fb77256f2/pkgs/build-support/fetchgithub/default.nix#L32-L44) so maybe try asking on https://discourse.nixos.org/ how people manage private repositories with that?

Personally I wouldn't want my private github credentials in the nix store but I don't think it's a big deal for some Modartt credentials on my personal laptop.

> Should I also drop all those hardcoded Pianoteq versions in the meanwhile? Does anyone really need or want Pianoteq 6 here?

Let's not delete anything... People have contributed the version of Pianoteq that they own. Personally I own and use Pianoteq 6.
