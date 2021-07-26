From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Mon, 26 Jul 2021 07:37:41 +0000
Message-ID: <131416.c886455372@nixpkgs.nixlore.dev>
In-Reply-To: <131416@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#issuecomment-886455372
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pseudocode
in startx.nix
```
if nodm then
	services.display-manager.enable = false
```

there doesn't seem to be a reason for job.execCmd = ""; so i'll just remove that
