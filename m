From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix build on x86_64-darwin
Date: Sun, 13 Nov 2022 15:55:23 +0000
Message-ID: <199940.c1312762462@nixpkgs.nixlore.dev>
In-Reply-To: <199940@nixpkgs.nixlore.dev>
References: <199940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199940#issuecomment-1312762462
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the [job report][1] for nixpkgs-22.05-darwin, but I don’t see any failures for edk2-uefi-shell. It also won’t build locally due to being an unsupported platform, which is what I should expect. Can you help point me in the right direction to where you’re seeing the failure on Hydra?

[1]: https://malob.github.io/nix-review-tools-reports/
