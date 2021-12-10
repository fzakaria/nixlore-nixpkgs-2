From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Fri, 10 Dec 2021 10:52:19 +0000
Message-ID: <149539.c990863755@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-990863755
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or alternatively override the input referencing the fix commit bcb4b714bdddec94d88ff974f242cdb3f3308dac:
```
nix flake update --override-input nixpkgs 'https://github.com/NixOS/nixpkgs/archive/bcb4b714bdddec94d88ff974f242cdb3f3308dac.tar.gz'
sudo nixos-rebuild switch --flake .
```
