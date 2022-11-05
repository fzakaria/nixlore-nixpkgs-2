From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udevRules: missing documentation
Date: Sat, 05 Nov 2022 16:56:23 +0000
Message-ID: <199671.c1304588351@nixpkgs.nixlore.dev>
In-Reply-To: <199671@nixpkgs.nixlore.dev>
References: <199671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199671#issuecomment-1304588351
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, now I see that every package making use of `udevRules` uses it in the install phase separately. I thought the `stdenv.mkDerivation` builder would use it. OK.
