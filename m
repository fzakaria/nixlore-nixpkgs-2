From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.140 -> 0.0.141
Date: Thu, 27 Oct 2022 16:52:33 +0000
Message-ID: <197994.c1293808893@nixpkgs.nixlore.dev>
In-Reply-To: <197994@nixpkgs.nixlore.dev>
References: <197994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197994#issuecomment-1293808893
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently enabling that just causes it to magically work.
*What*

`ELECTRON_ENABLE_STACK_DUMPING=true NIXPKGS_ALLOW_UNFREE=1 nix run github:Infinidoge/nixpkgs/bump/discord-canary#discord-canary --impure`
Runs just fine, no error.
