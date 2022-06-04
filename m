From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server missing wrapping scripts checking ABI compatibility
Date: Sat, 04 Jun 2022 22:24:01 +0000
Message-ID: <175565.c1146694437@nixpkgs.nixlore.dev>
In-Reply-To: <175565@nixpkgs.nixlore.dev>
References: <175565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175565#issuecomment-1146694437
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Thank you for the explanation.

This seems like an improvement either way. I just feel like it would take (at least me) a while to figure out how to do it.

The ABI_HASHES seem to get generated somewhere in here: https://github.com/haskell/haskell-language-server/blob/b5a37f7fc360596899cb2945f363030f44156415/GNUmakefile
