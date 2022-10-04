From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alacritty: init
Date: Tue, 04 Oct 2022 08:38:10 +0000
Message-ID: <194233.c1266601161@nixpkgs.nixlore.dev>
In-Reply-To: <194233@nixpkgs.nixlore.dev>
References: <194233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194233#issuecomment-1266601161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so It is easier to configure alacritty using nix

It is only adding alacrity to systemPackages and overcomplicating the following plain text setting. 

```
etc."xdg/alacritty/alacritty.yml".text = ''
'';
```

Right now the value of this is not very high and if we add more and more modules like this we run into the same trap home-manager is, that managing before simply things that were literally plain text become complicated and need to be translated into nix syntax before.
