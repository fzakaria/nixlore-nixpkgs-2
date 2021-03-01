From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Mon, 01 Mar 2021 03:18:16 +0000
Message-ID: <114024.c787607457@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-787607457
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LuigiPiucco 
> I have not tested with 20.09 and just overriding steam and the module. I build my config from master with nix flakes. Could you try it?

I ported my config to flakes and switched to unstable which has all of the commits in this PR merged. Games still don't run and the proton debug log once again indicates that DXVK can't find a video adapter.

My config is here: https://github.com/starcraft66/os-config
