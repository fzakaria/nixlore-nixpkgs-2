From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Thu, 24 Feb 2022 22:14:31 +0000
Message-ID: <161585.c1050316262@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1050316262
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this pretty much settles it that it's `spwgen` we're supposed to use =)
https://github.com/mjmunger/pwgen_secure/blob/master/spwgen.py#L3

That repo certainly matches the nixpkg's source ;)
https://github.com/NixOS/nixpkgs/pull/161585/files#diff-204286d476a0729ddd56a9bae79a43f5420198bb6c452b21da8227f36d0df63eR16
