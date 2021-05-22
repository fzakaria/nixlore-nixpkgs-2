From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Sat, 22 May 2021 22:27:33 +0000
Message-ID: <123376.c846471121@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-846471121
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you all try with #124076

```
env -i nix-build nixos/release.nix -A iso_minimal_new_kernel.x86_64-linux
```

I'm trying with `($root)` instead of nothing. Hopefully that helps in the other situation. But my understanding is that `($root)` should be equivalent to not qualifying it.

Not yet in, but I'll try tackling the date issue now.
