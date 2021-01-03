From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Wrap an unwrapped derivation
Date: Sun, 03 Jan 2021 04:55:56 +0000
Message-ID: <106959.c753568008@nixpkgs.nixlore.dev>
In-Reply-To: <106959@nixpkgs.nixlore.dev>
References: <106959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106959#issuecomment-753568008
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably does not, as nix-index only relies on `nix-env`. A better option might be to remove the wrapper altogether.
