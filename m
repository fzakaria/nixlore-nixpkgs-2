From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.3 -> 0.1.4
Date: Sat, 14 Jan 2023 23:00:38 +0000
Message-ID: <210529.c1382955864@nixpkgs.nixlore.dev>
In-Reply-To: <210529@nixpkgs.nixlore.dev>
References: <210529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210529#issuecomment-1382955864
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue with ia-writer-duospace is https://github.com/NixOS/nix/issues/2333: some uploads from the past lack a Content-Encoding header (and you don't see the issue apart from with ia-writer-duospace because every other affected derivation has been rebuilt since then)

back to the PR at hand: since 22.11 is currently on nix-index 0.1.3, and 0.1.4 fixes a substantial bug with nix-locate (which e.g. breaks the fish command-not-found handler), adding the backport label
