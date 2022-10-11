From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devspace: 5.18.5 --> 6.1.1
Date: Tue, 11 Oct 2022 02:29:19 +0000
Message-ID: <195388.c1274008924@nixpkgs.nixlore.dev>
In-Reply-To: <195388@nixpkgs.nixlore.dev>
References: <195388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195388#issuecomment-1274008924
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/loft-sh/devspace/releases/tag/v6.0.0 says this has a breaking change so I am not sure if I want to merge this per [criteria for backporting changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes). You can always use an [overlay](https://nixos.wiki/wiki/Overlays) / use the package from unstable if you are on 22.05.

(And yeah as ofborg says you need to target release-22.05 branch if you wish to make changes to 22.05)
