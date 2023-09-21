From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: 2023.8.3 -> 2023.9.0
Date: Thu, 21 Sep 2023 16:01:08 +0000
Message-ID: <256420.c1729871547@nixpkgs.nixlore.dev>
In-Reply-To: <256420@nixpkgs.nixlore.dev>
References: <256420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256420#issuecomment-1729871547
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there’s no rationale given for those changes

I think the expression is now easier to understand. It uses hooks which is what you're supposed to do.
It also relies on upstream's `npm build` to build the native Rust code rather than `buildRustPackage`.
Finally, this change allows using `nix-update` to update bitwarden.
