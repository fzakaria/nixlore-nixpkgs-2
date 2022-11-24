From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcast: Add macos support
Date: Thu, 24 Nov 2022 21:45:56 +0000
Message-ID: <193595.c1326853841@nixpkgs.nixlore.dev>
In-Reply-To: <193595@nixpkgs.nixlore.dev>
References: <193595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193595#issuecomment-1326853841
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked but as far as I can tell this never built correctly on hydra for x86: https://hydra.nixos.org/job/nixpkgs/trunk/snapcast.x86_64-darwin. But seems to be fine for aarch64: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/snapcast.aarch64-darwin. So consider restricting to aarch64-darwin, maybe?
