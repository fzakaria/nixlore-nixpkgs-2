From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Sun, 14 Apr 2024 02:33:35 +0000
Message-ID: <230623.c2053863674@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2053863674
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I drafted a WIP module that defines a wazuh-agent service. https://github.com/V3ntus/nixpkgs/commit/9878cd4e196424fe497303d20ef68fe4bfc578e8

~~I'm not quite sure how to test it, I've set my repo as the only channel, yet I can't get my config to see the service or the package. Probably just my lack of nix knowledge/experience, could also be syntax issues I introduced.~~ I pushed a commit that adds `wazuh` to the top-level `all-packages.nix` as well as the `wazuh-agent` module to `module-list.nix`, but I should've [read the docs](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages) first
