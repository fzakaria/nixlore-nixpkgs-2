From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blitz: 1.0.1 -> 1.0.2
Date: Sat, 26 Nov 2022 13:43:13 +0000
Message-ID: <202877.c1328048962@nixpkgs.nixlore.dev>
In-Reply-To: <202877@nixpkgs.nixlore.dev>
References: <202877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202877#issuecomment-1328048962
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please update license according to:

> Blitz++ is distributed under the Perl Artistic License version 2.0 (see below),
> the simplified BSD license (see COPYRIGHT), or the GNU Lesser General Public 
> License, version 3 (see COPYING and COPYING.LESSER) or any later version.  
> Please choose whichever license best suits your needs.

```nix
license = with licenses; [ artistic2 /* or */ bsd3 /* or */ lgpl3Plus ];
```
