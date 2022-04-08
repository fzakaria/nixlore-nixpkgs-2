From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.2.0 -> 7.0.0
Date: Fri, 08 Apr 2022 17:28:28 +0000
Message-ID: <165291.c1093115300@nixpkgs.nixlore.dev>
In-Reply-To: <165291@nixpkgs.nixlore.dev>
References: <165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165291#issuecomment-1093115300
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that `rc3` works on mac. 

Slightly outside the scope of this @alyssais, I am extremely appreciative for all of your work keeping this derivation working so well. I was just able to get a reasonably-performant NixOS VM running on a Windows 11 work machine via QEMU sourced from a WSL installation of nix on debian (I know that's turtles all the way down, but doing it through WSL is somehow a lot more familiar for a mac/linux user than trying to install QEMU natively on Windows and deal with all the options that way. The most complicated part was recompiling the WSL kernel to enable KVM: https://boxofcables.dev/kvm-optimized-custom-kernel-wsl2-2022/)

The ability to then mount volumes there and on an equivalent image on macOS through 9p provides a pretty good experience for having a clean path to NixOS on Windows/Mac without too many compromises.
