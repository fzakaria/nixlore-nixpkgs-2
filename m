From: "valodzka" <valodzka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Fri, 17 May 2024 11:10:34 +0000
Message-ID: <250382.c2117339519@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-2117339519
X-GitHub-Login: valodzka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask where did you find more information on the sandboxing ?

I simply ran `nix show-config --extra-experimental-features nix-command | grep sandbox` on Debian and on NixOS and saw the difference.
