From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Mon, 24 Aug 2020 17:03:43 +0000
Message-ID: <95903.c679250376@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-679250376
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp There's a purity/reproducibility problem still, but I guess that's not the worst thing.

Absent proper support for detached signatures the closest thing to a "right" way to do this is to teach Nix's hashing to ignore the signature field :sob:
