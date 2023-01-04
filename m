From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 04 Jan 2023 18:58:46 +0000
Message-ID: <207108.c1371303109@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#issuecomment-1371303109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd still be hesitant to merge this, because it's based on a [third-party project (your nix-monitored)](https://github.com/ners/nix-monitored) for [a third-party project (nix-output-monitor)](https://github.com/maralorn/nix-output-monitor) for Nix. What about at least trying to upstream your `nix-monitored` to `nix-output-monitor`? Also ping @maralorn, I'd like to hear their opinion on this integration here
