From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Mon, 16 May 2022 13:04:41 +0000
Message-ID: <172668.c1127647030@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#issuecomment-1127647030
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ners we have that. https://nixos.org/download.html#nixos-virtualbox

I guess most people use VirtualBox, so we should try to make that work. We can disable it when it breaks. We can still soft recommend "Known to work (best) in "VMware Player / KVM/Qemu". (it would be good not to recommend unfree software)

Slightly different topic: What's the story after install? Are the extensions installed by default in `hardware-configuration.nix`?

And is this actually tested?
