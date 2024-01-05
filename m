From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Fri, 05 Jan 2024 06:34:42 +0000
Message-ID: <255923.c1878194823@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1878194823
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running jupyter `nix-shell  -p python3Packages.jupyter  --run 'jupyter notebook'` from current release-23.11, commit c1be43e8e837b8dbee2. It includes the backported PR. Still I'm getting the same error, fix doesnt work fo me. @natsukium
