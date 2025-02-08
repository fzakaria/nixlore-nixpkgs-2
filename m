From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jnethack: init at 3.6.7-0.1
Date: Sat, 08 Feb 2025 13:28:35 +0000
Message-ID: <246918.c2645598441@nixpkgs.nixlore.dev>
In-Reply-To: <246918@nixpkgs.nixlore.dev>
References: <246918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246918#issuecomment-2645598441
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to use `generic.nix`, similar to many other programs. It does have the unfortunate consequence of not being easily overridable though. Also, this results in a CI error (new package added to top-level/all-packages) which can be ignored, or I could migrate nethack to by-name.
