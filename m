From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager doesn't start up automatically when NetworkManager-wait-online is disabled
Date: Tue, 19 Jul 2022 16:28:47 +0000
Message-ID: <181237.c1189305651@nixpkgs.nixlore.dev>
In-Reply-To: <181237@nixpkgs.nixlore.dev>
References: <181237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181237#issuecomment-1189305651
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! Sorry from the NixOS Wiki page I can not see what we should do. The example with flakes seems to test the branch `pipewireldpath`, and includes some `pipewire` specific configuration settings. Maybe we could improve the Wiki page?

yes since its an example

> Anyways, I saw that the PR was merged a few hours ago, so I guess it works!

i only tested it by running the tests with `nix build -f . "nixosTests.networking.scripted"` 

though all of those already worked before
