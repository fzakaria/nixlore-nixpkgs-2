From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bottles: cleanup"
Date: Wed, 20 Apr 2022 20:54:11 +0000
Message-ID: <169480.r947751385@nixpkgs.nixlore.dev>
In-Reply-To: <169480@nixpkgs.nixlore.dev>
References: <169480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169480#pullrequestreview-947751385
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To my knowledge
`nix-shell maintainers/scripts/update.nix --argstr package bottles` is not intended to work for packages with fetchFromGithub. Instead you should use e.g. https://github.com/Mic92/nix-update


I don't know though why fetchFromGithub doesn't do "magic" to make this work.
