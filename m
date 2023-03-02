From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libXi pkg-config does not include xorg.libXfixes cflags
Date: Thu, 02 Mar 2023 17:45:02 +0000
Message-ID: <172748.c1452267762@nixpkgs.nixlore.dev>
In-Reply-To: <172748@nixpkgs.nixlore.dev>
References: <172748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172748#issuecomment-1452267762
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already propagate libXfixes and libXext in libXi 

xorg/overrides.nix
```
    propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ xorg.libXfixes xorg.libXext ];
```
