From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: simplify and document wifi setup
Date: Sat, 14 Aug 2021 20:29:20 +0000
Message-ID: <134030.c898955560@nixpkgs.nixlore.dev>
In-Reply-To: <134030@nixpkgs.nixlore.dev>
References: <134030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134030#issuecomment-898955560
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This only applies to the minimal installer which doesn't have NetworkManager if I understand correctly

While the manual specifically says *minimal* installer, I guess the instructions will work even when running NetworkManager.


> If you use the "graphical" installer, network manager is enabled and you can use nmtui which is far easier, being a terminal gui

To save time, I've never downloaded the graphical installer so I couldn't say.
The minimal installer doesn't have `nmtui`, though:  configuring a wifi network was painful enough to open this PR.
