From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: 0.5.0 -> 0.5.1
Date: Wed, 12 Jan 2022 21:59:35 +0000
Message-ID: <139613.c1011489648@nixpkgs.nixlore.dev>
In-Reply-To: <139613@nixpkgs.nixlore.dev>
References: <139613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139613#issuecomment-1011489648
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the csv file of `penlight,https://github.com/lunarmodules/Penlight.git,,,,,alerque` tells luarocks-nix to find a rockspec directly in the repo (usually a dev version but no way to tell in advance).

@alerque did you edit manually this chunk 
https://github.com/NixOS/nixpkgs/commit/9d753f27043a2c513e89e1317bde186119b51411#diff-5907dc7a16a18d3c7ce0d98e89c9c340d2fd2686e20a1592371bb1bb11b3ba89R1960  ?

Could be a bug, could be a change of the rockspec in the penlight repository
