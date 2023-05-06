From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty fails to launch
Date: Sat, 06 May 2023 08:33:45 +0000
Message-ID: <230218.c1537090175@nixpkgs.nixlore.dev>
In-Reply-To: <230218@nixpkgs.nixlore.dev>
References: <230218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230218#issuecomment-1537090175
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings 

```
nix run nixpkgs?rev=1a411f23ba299db155a5b45d5e145b85a7aafc42#kitty
```

works for me on gnome wayland, so maybe there is something else in your configuration ?

I guess two approaches, either bisect nixpkgs or bisect your configuration. 
if you try nixos-rebuild build-vm does it run inside qemu ?
