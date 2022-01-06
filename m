From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: integer-simple does not exist for >= GHC 9.0
Date: Thu, 06 Jan 2022 16:46:51 +0000
Message-ID: <153742.c1006740280@nixpkgs.nixlore.dev>
In-Reply-To: <153742@nixpkgs.nixlore.dev>
References: <153742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153742#issuecomment-1006740280
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ghcHEAD` derivation has the necessary code for `ghc-bignum` already, it's just a matter of porting the changes back to 9.0 and 9.2. I missed this and thought the switch would be for 9.4 for some reason, thanks for the report.
