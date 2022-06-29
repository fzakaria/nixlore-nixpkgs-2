From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: detects parallels virtualization
Date: Wed, 29 Jun 2022 12:25:00 +0000
Message-ID: <179487.c1169916593@nixpkgs.nixlore.dev>
In-Reply-To: <179487@nixpkgs.nixlore.dev>
References: <179487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179487#issuecomment-1169916593
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@catap systemd rebuilds are a pretty hefty mass-rebuild on our side, so would need to go through the nixpkgs staging cycle.

Please poke upstream to cherry-pick this into a point release. They did this before. We only apply nixos-specific patches.
