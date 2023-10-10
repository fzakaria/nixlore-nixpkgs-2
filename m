From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: set nixpkgs.pkgs instead of _module.args.pkgs
Date: Tue, 10 Oct 2023 11:27:23 +0000
Message-ID: <259797.c1755130768@nixpkgs.nixlore.dev>
In-Reply-To: <259797@nixpkgs.nixlore.dev>
References: <259797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259797#issuecomment-1755130768
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgs is there for convenience and historical reasons (I guess we could call it that). I don't think having it is all that problematic, albeit unnecessary.

The problem with that is, it doesn't have to actually be the same `pkgs` your system is built from.

> Not super happy about changing the behavior, but considering the nixpkgs.config checks works better after this, I'm confident that it's an improvement.

I'd actually argue that changing this behavior is a good thing, even though it's unfortunately very subtle. We should really try to make things more consistent around how NixOS configurations are created.
