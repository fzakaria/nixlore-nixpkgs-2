From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: 0.3.0 -> 0.5.0
Date: Thu, 26 May 2022 10:06:49 +0000
Message-ID: <174626.c1138371504@nixpkgs.nixlore.dev>
In-Reply-To: <174626@nixpkgs.nixlore.dev>
References: <174626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174626#issuecomment-1138371504
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add the alias like in #174628. I think that the full name will making it easier to find the package via the search (especially since we don't really have a tagging system), but people that know the application are likely to just try `nix-shell -p wormhole-rs` given that this is the binary name.

Also, I suggest backporting this change to the coming release, because the previous versions have a compatibility bug with the other client implementations.
