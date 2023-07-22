From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vulkan-sdk: 1.3.254 -> 1.3.257
Date: Sat, 22 Jul 2023 05:25:51 +0000
Message-ID: <243780.c1646494323@nixpkgs.nixlore.dev>
In-Reply-To: <243780@nixpkgs.nixlore.dev>
References: <243780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243780#issuecomment-1646494323
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if the package in question actually needs a bleeding-edge Vulkan header at all.

Yes they require that version indeed, my original approach was to use the updated versions only within yuzu, but that will imply duplicating almost the full Vulkan SDK inside of it.
