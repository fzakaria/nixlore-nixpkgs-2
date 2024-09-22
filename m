From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMware guest additions support for aarch64
Date: Sun, 22 Sep 2024 19:48:13 +0000
Message-ID: <147650.c2366936106@nixpkgs.nixlore.dev>
In-Reply-To: <147650@nixpkgs.nixlore.dev>
References: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650#issuecomment-2366936106
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I just used my own local vmware-guest.nix (disabling the system one), in which I made the two changes that are in kjeremy's PR ^

Could you elaborate how you did that? The furthest I got still gives me

```
error: The option `services.vmwareGuest' in `/nix/store/qkzr5clkyq7j6n43qs5ff73in6c3wacv-source/nixos/modules/virtualisation/vmware-guest.nix' is already declared in `/nix/store/cvxbahsifpmhwv5asdb1kanp9kdz71cq-source/hostSpecific/m-nix-vm/guest-system-fixed.nix'.
```
