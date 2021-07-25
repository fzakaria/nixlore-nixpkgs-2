From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helvum: build broken on unstable
Date: Sun, 25 Jul 2021 18:52:45 +0000
Message-ID: <131498.c886242894@nixpkgs.nixlore.dev>
In-Reply-To: <131498@nixpkgs.nixlore.dev>
References: <131498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131498#issuecomment-886242894
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 as it currently stands, I don't think it's possible to override the `pipewire-rs` dependency with a nix-built one. Though I have made a nix derivation for it, there's no way to propagate it to `helvum` using `buildRustPackage`. In turn, I'll wait and see what Ryuukyu does upstream.
