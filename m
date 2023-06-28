From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32cubemx: add working desktop file
Date: Wed, 28 Jun 2023 19:19:29 +0000
Message-ID: <203422.c1611963042@nixpkgs.nixlore.dev>
In-Reply-To: <203422@nixpkgs.nixlore.dev>
References: <203422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203422#issuecomment-1611963042
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get it working with `copyDesktopItems` but had no luck. Ended up using `makeDesktopItem` and copying the generated file to the correct directory in $out.
