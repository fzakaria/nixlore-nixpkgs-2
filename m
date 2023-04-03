From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: 22.12 -> 23.03
Date: Mon, 03 Apr 2023 17:26:12 +0000
Message-ID: <224062.c1494706551@nixpkgs.nixlore.dev>
In-Reply-To: <224062@nixpkgs.nixlore.dev>
References: <224062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224062#issuecomment-1494706551
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As amended, I'm now able to build and run this successfully on aarch64-darwin.

One thing that's a little odd is that running `hx --health` complains `Runtime directory does not exist: /nix/store/...-helix-23.03/bin/runtime` -- but since the wrapper setting `HELIX_RUNTIME` is pointing at the right place (and _does_ get found/used), I assume that's built-in behavior to support running from a source tree and harmless.
