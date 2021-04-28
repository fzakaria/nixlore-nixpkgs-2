From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: build poppler with NSS to enable PDF signing
Date: Wed, 28 Apr 2021 09:34:20 +0000
Message-ID: <120928.c828308672@nixpkgs.nixlore.dev>
In-Reply-To: <120928@nixpkgs.nixlore.dev>
References: <120928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120928#issuecomment-828308672
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find `withNss` the best. Why not have this option for `okular` as well? Then people who care about not having another `poppler` in store can switch it off.
