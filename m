From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Remove openssl_1_1 from fhsenv
Date: Sat, 13 May 2023 20:16:29 +0000
Message-ID: <231533.c1546742879@nixpkgs.nixlore.dev>
In-Reply-To: <231533@nixpkgs.nixlore.dev>
References: <231533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231533#issuecomment-1546742879
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though ruby 3.1, which is fixed on staging-next.

Merging master into staging-next right now I get:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix why-depends -f . --derivation protontricks openssl_1_1                                                                                    22:15:32
'protontricks' does not depend on 'openssl_1_1'
