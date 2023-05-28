From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: make --use-substitutes/-s/--substitute-on-destination work with flakes
Date: Sun, 28 May 2023 17:59:48 +0000
Message-ID: <232459.r1448348831@nixpkgs.nixlore.dev>
In-Reply-To: <232459@nixpkgs.nixlore.dev>
References: <232459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232459#pullrequestreview-1448348831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no issue with this, but I'm surprised that `nix copy --derivation` would benefit from `-s` flag.  Perhaps if you use import-from-derivation or something.

I mean, I'd rather expect it to be relevant on the `nix-store -r` invocation on the following line.
