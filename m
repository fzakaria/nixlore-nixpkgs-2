From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild cannot be made to build locally with a remote target
Date: Thu, 19 Jan 2023 01:27:27 +0000
Message-ID: <211459.c1396324678@nixpkgs.nixlore.dev>
In-Reply-To: <211459@nixpkgs.nixlore.dev>
References: <211459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211459#issuecomment-1396324678
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ISTM that this is really undesirable magic. Perhaps we could:
1. Cause lack of `--build-host` to always cause builds to happen locally.
2. Temporarily cause both `--build-host` set to `localhost` as well as `--build-host` unset when `--target-host` is set to cause a warning about recently changed semantics to be printed.

Would you consider this reasonable?

E: My message crossed itself with your edit and it does seem we do agree (at least as far as (1) is concerned).
