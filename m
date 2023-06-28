From: "gr4phite" <gr4phite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Wed, 28 Jun 2023 13:41:30 +0000
Message-ID: <162686.c1611437125@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-1611437125
X-GitHub-Login: gr4phite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be wrong here, but doesn't

https://github.com/NixOS/nixpkgs/blob/50add64e1d90ad9bda1ebcf11dd45ea3993a1e32/nixos/modules/virtualisation/container-config.nix#L14

mean that setting `networking.useHostResolvConf = mkForce false;` in the container's config fix this?
