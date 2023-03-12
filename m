From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libliftoff Project version: 0.5.0-dev
Date: Sun, 12 Mar 2023 07:00:47 +0000
Message-ID: <219571.c1465107685@nixpkgs.nixlore.dev>
In-Reply-To: <219571@nixpkgs.nixlore.dev>
References: <219571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219571#issuecomment-1465107685
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [root@Nixos:~]# ls -lah /dev/dri/by-path/* ls: /dev/dri/by-path/*: No such file or directory
> 
> this is my output. Any ideas how to install a wlroots version works on pi4 hardwares?

I think this means its not the issue with wlroots, but indeed something wrong with drivers or udev Have you tried non nixos distro ?

I dont have experience with raspberrypi, but if you have a working versions with non nixos, then we can try to figure out the difference
