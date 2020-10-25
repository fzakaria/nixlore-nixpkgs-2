From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build --flake` and `nixos-rebuild build --flake .` produce different results
Date: Sun, 25 Oct 2020 22:18:09 +0000
Message-ID: <101648.c716221464@nixpkgs.nixlore.dev>
In-Reply-To: <101648@nixpkgs.nixlore.dev>
References: <101648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101648#issuecomment-716221464
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what I would do is deploy a new version of the script with `set -x` at the top to get a trace
