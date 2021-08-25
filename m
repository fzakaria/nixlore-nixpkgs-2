From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 14:37:20 +0000
Message-ID: <133753.c905557991@nixpkgs.nixlore.dev>
In-Reply-To: <133753@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#issuecomment-905557991
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These additions are to support [openfoodfacts](https://github.com/ngi-nix/openfoodfacts-server) which makes heavy use of mod_perl.

https://github.com/ngi-nix/openfoodfacts-server/blob/main/cpanfile

Wasnt sure what the correct approach was for the modules that upstream stopped supporting, do you reckon that it would be best to keep them local to this SON project? Is there a criteria for adding Perl packages that I should keep in mind?
