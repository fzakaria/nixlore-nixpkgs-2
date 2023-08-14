From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Mon, 14 Aug 2023 19:38:03 +0000
Message-ID: <239450.c1677949846@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1677949846
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catches, fixed both I think by cribbing from [Rise of the Triad](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/games/rott/default.nix#L14). 

unwrapped binary goes to libexec and we do the `cd` in the wrapper along with a direct `exec`.
