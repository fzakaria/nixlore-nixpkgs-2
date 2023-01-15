From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Sun, 15 Jan 2023 12:42:50 +0000
Message-ID: <210701.r1249207645@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#pullrequestreview-1249207645
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm honestly quite surprised, that my changes did inspire other modules :)

But I'm not honestly sure if the nested configuration in DokuWiki style is required here. As far as I can tell from [the wp docs](https://developer.wordpress.org/apis/wp-config-php/), the WordPress config only uses constants and we should be able to get a way with only the "encode nix values as PHP" part (see proposed change).

Please not that I did not do a full test of these changes, those are just suggestions thoughts from reading the nix. So I hope my proposed changes won't introduce {PHP,nix} syntax errors.
