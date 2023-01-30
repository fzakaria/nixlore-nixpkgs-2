From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert #178290: nixos/virtualisation: add option
Date: Mon, 30 Jan 2023 15:55:18 +0000
Message-ID: <213519.r1275451529@nixpkgs.nixlore.dev>
In-Reply-To: <213519@nixpkgs.nixlore.dev>
References: <213519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213519#pullrequestreview-1275451529
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed, I get a time-out with `nix-build -A nixosTests.networking.scripted.sit` prior to this change, and it completes almost immediately after this change. Let's get this in so nixos-unstable can update again :D

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
