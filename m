From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcrypt: 1.9.4 -> 1.10.1
Date: Thu, 31 Mar 2022 21:52:38 +0000
Message-ID: <166292.c1085161461@nixpkgs.nixlore.dev>
In-Reply-To: <166292@nixpkgs.nixlore.dev>
References: <166292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166292#issuecomment-1085161461
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the review.

As far as I can tell, `libotr` is already part of libgcrypt’s passthru.tests: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libgcrypt/default.nix#L70-L72.  On the 1.10.0 update (attempt), the issue was caught during review, so the update did not occur at all.

Best.
