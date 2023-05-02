From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.github-copilot-cli-fish: init at 0.1.33
Date: Tue, 02 May 2023 03:17:27 +0000
Message-ID: <229329.c1530813122@nixpkgs.nixlore.dev>
In-Reply-To: <229329@nixpkgs.nixlore.dev>
References: <229329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229329#issuecomment-1530813122
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following command worked fine.
```
nix-shell -p 'wrapFish { pluginPkgs = with fishPlugins; [ github-copilot-cli-fish ]; }' -p github-copilot-cli -I nixpkgs=. --run fish
```
