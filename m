From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: 1.12.48 -> 1.12.49
Date: Wed, 24 Mar 2021 09:14:38 +0000
Message-ID: <117329.c805633268@nixpkgs.nixlore.dev>
In-Reply-To: <117329@nixpkgs.nixlore.dev>
References: <117329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117329#issuecomment-805633268
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `en_GB.UTF-8`. Though, I rarely open yelp anyway.

I have seen that error in the past. I thought we did not upgrade itstool to avoid this issue https://github.com/itstool/itstool/issues/22 but apparently we did:

https://github.com/NixOS/nixpkgs/commits/070bfc96b7446e7d2653a1913b9bc4082d529638/pkgs/development/tools/misc/itstool/default.nix
