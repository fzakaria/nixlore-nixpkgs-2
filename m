From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Mon, 11 Mar 2024 15:45:39 +0000
Message-ID: <165636.c1988757314@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1988757314
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For mesa specifically, there's a Flake for using mesa-git without rebuilding anything else: https://github.com/chaotic-cx/nyx.
[It is very hacky though](https://github.com/chaotic-cx/nyx/blob/main/modules/nixos/mesa-git.nix) (note that there are two methods).

Still, I don't think that mesa has that many dependants? Like, if you make a test environment that has only the minimum required to test your thing (e.g. by using as compositor something like Gamescope or Sway), there shouldn't be many rebuilds.
