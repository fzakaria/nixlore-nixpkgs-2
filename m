From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sun, 18 Dec 2022 15:31:14 +0000
Message-ID: <195606.c1356822541@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1356822541
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have nix installed on an arm mac right now. I'm not sure how to test things in a nixpkgs pull request though, but if you tell me what to run I can try it out if that helps.

I believe you can use `nixpkgs-review pr 195606` (or `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 195606"`). However, ofborg (ci) will test on darwin anyway (it will just take some time).
