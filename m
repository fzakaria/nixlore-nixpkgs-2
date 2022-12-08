From: "cakmakb" <cakmakb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia drivers fail to install
Date: Thu, 08 Dec 2022 11:02:11 +0000
Message-ID: <205125.c1342537947@nixpkgs.nixlore.dev>
In-Reply-To: <205125@nixpkgs.nixlore.dev>
References: <205125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205125#issuecomment-1342537947
X-GitHub-Login: cakmakb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply! 

It doesn't make sense for me either but thats just what happens. If I boot the same installation media on my old Schenker Laptop copy

```console
# NVIDIA drivers are unfree.
  nixpkgs.config.allowUnfree = true;

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.opengl.enable = true;
```

from the [Wiki](https://nixos.wiki/wiki/Nvidia) it works. If I do exactly the same on the HP it fails.
