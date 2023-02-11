From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libva1-minimal on unstable
Date: Sat, 11 Feb 2023 00:15:37 +0000
Message-ID: <215664.c1426518075@nixpkgs.nixlore.dev>
In-Reply-To: <215664@nixpkgs.nixlore.dev>
References: <215664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215664#issuecomment-1426518075
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YellowOnion 
I've added `programs.steam.enable = true` to my configuration, and it builds

you can try building it locally using
```
nixos-rebuild build --flake github:kirillrdy/dotfiles#shinseikai
```
it also built libva from source but without issues,

this is also on "x86_64-linux"

1) if you remove `programs.steam.enable = true` ? does it build passes ? ( just checking )
2) if so, then you need to try disabling other parts of your configuration ( overlays etc )

also, if you can provide steps to try reproduce the issue, i would be happy to give it a try
