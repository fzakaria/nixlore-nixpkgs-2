From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.77.0
Date: Wed, 02 Jun 2021 11:03:11 +0000
Message-ID: <124502.c852933000@nixpkgs.nixlore.dev>
In-Reply-To: <124502@nixpkgs.nixlore.dev>
References: <124502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124502#issuecomment-852933000
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If possible I would rather avoid adding more things to bootstrap tools  since anything in there is rather annoying to update.

Since curl itself is part of bootstrap tools already however. If I'm not mistaken we only need curl as native input and don't link against it, if that's the case the bootstrap version can be propagated much further in the stdenv stages possibly eliminating curl as a dependency alltogether.
