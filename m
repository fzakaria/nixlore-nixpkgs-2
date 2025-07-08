From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 08 Jul 2025 05:59:09 +0000
Message-ID: <225743.c3047477791@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3047477791
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@immae](https://github.com/immae) I saw you have the same device.
> ## TLDR: Use the nixos unstable channel with Linux Kerne 6.15.4 and import my config.
>
> {
>   imports =
>     [ # Include the results of the hardware scan.
>       ./hardware-configuration.nix
>       <nixos-hardware/dell/xps/13-9315>
>       ./dell-xps-9315-mic.nix
>       ./dell-xps-9315-cam.nix
>     ];
>
>   boot.kernelPackages = pkgs.linuxPackages_6_15;

Thank you for your report @CyberT3C it’s promising, I will try it on my side! I think you forgot to share your files, especially the last two files of the import and maybe-relevant parts of hardware-configuratino ;)

if you did in a previous comment can you share them again? github comments are not easy to search, I didn’t find a previous message from you in this thread

Edit: found in https://github.com/CyberT3C/nixos-config
