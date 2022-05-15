From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.8.4 -> 0.8.5
Date: Sun, 15 May 2022 17:59:30 +0000
Message-ID: <172988.c1126987469@nixpkgs.nixlore.dev>
In-Reply-To: <172988@nixpkgs.nixlore.dev>
References: <172988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172988#issuecomment-1126987469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works for me. I think we can offer migration path using `stateVersion` where older nixos installation get sqlite as default whereas for newer versions we use postgresql. But I would keep this out of scope of this PR. If you don't want to put as much time into that you could also recommend to setup postgresql in the nixos module options.
