From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 05:17:20 +0000
Message-ID: <144808.c962396950@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962396950
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The second the file is dirty it fails with that error. What I change seems to have no impact thinking

Ah, what actually happened in this case is that Nix probably cached the failure. You can fix this by actually changing the derivation (for example, on `preCheck` just type any garbage and try to build again).

I concur that this is quite a odd behavior from Nix.
