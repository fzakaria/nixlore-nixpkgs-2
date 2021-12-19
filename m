From: "cstroe" <cstroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-kcm allows you to install themes which cannot work
Date: Sun, 19 Dec 2021 15:46:26 +0000
Message-ID: <99070.c997414204@nixpkgs.nixlore.dev>
In-Reply-To: <99070@nixpkgs.nixlore.dev>
References: <99070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99070#issuecomment-997414204
X-GitHub-Login: cstroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what would the fix be here?  If all configuration in Nixos/Nix is supposed to be declarative, how could a tool like sddm-kcm work?

It seems like sddm-kcm should somehow be patched to be aware of Nixos/Nix and interact with Nix somehow to update configuration.  Maybe somehow create an [overlay](https://nixos.wiki/wiki/Overlays) on the [system level](https://nixos.wiki/wiki/Overlays#On_the_system_level)?  Something else?
