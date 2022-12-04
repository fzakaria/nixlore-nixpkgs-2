From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.143 -> 0.0.144
Date: Sun, 04 Dec 2022 00:30:45 +0000
Message-ID: <204070.r1203587089@nixpkgs.nixlore.dev>
In-Reply-To: <204070@nixpkgs.nixlore.dev>
References: <204070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204070#pullrequestreview-1203587089
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with:
```
NIXPKGS_ALLOW_UNFREE=1 nix run github:r-ryantm/nixpkgs/auto-update/discord-canary#discord-canary --impure
```
And seems to work just fine!

~~I wish `nix` just respected the config file/environment variables for allow unfree, etc, and would let you keep the rest pure. The fact that I have to tell it "Please listen to the configuration I specifically put there for you to listen to" is just annoying.~~

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>
