From: "Sesota" <Sesota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 07 Jan 2026 23:06:20 +0000
Message-ID: <230623.c3721209797@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3721209797
X-GitHub-Login: Sesota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DISCLAIMER: It's the first time that I'm contributing to Nix packages and sorry for newbie questions.

Thanks a lot @TheRealGramdalf for your precious work and documentation. Wish we could somehow help each other have a better, immutable, repeatable, simplified setup like in https://github.com/V3ntus/nixpkgs/issues/1#issuecomment-2077611354 with instructions so we could all be sync on the same env. I can even offer you a Proxmox NixOS VM with sufficient resources (32GB?) so you could test on the simplified flake without ruining your main machine's setup.

I went through all the discussion in this issue and in https://github.com/V3ntus/nixpkgs/issues/1. I reviewed the nixpkg PRs @V3ntus submitted (https://github.com/NixOS/nixpkgs/pull/309573) and looked at @paulvictor 's repo (https://github.com/paulvictor/wazuh.nix). I read through @TheRealGramdalf 's NixOS environment and Wazuh related nix files.

The point is that I'm pretty confused. I see no similarity between them. Even issues mentioned in https://github.com/TheRealGramdalf/nixos/tree/main/pkgs/wazuh aren't quite like the ones @V3ntus was dealing with.

E.g. @V3ntus and @sjdwhiting concluded that they are going to reverse engineer and implement Wazuh's `install.sh` in Nix and not use that script file directly; but in the documentation @TheRealGramdalf shared (https://github.com/TheRealGramdalf/nixos/blob/89b35f23bc173df56cbef49a45ce9c6d396a6d0b/pkgs/wazuh/README.md?plain=1#L180), I derive that he intends to use it.

Another confusing thing is that @paulvictor seems to have managed to implement a working wazuh-agent flake but IDK how @TheRealGramdalf 's version is claimed to have numerous issues.

I think we got so close to a working setup several times in the last 2 years and even managed to submit PRs but somehow the last push wasn't done and IDK what was that last push :D I want to do that last push but I'm somehow overwhelmed by the amount of issues mentioned in https://github.com/TheRealGramdalf/nixos/tree/main/pkgs/wazuh while I expected everything to be almost taken care of.

Can someone help me with this confusion? Again, sorry to bother you all but I really (eagerly :D) want this case to be resolved and am willing to find a way to contribute.
