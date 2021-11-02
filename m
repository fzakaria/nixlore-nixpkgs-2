From: "DerickEddington" <DerickEddington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Tue, 02 Nov 2021 05:46:57 +0000
Message-ID: <132206.c957119203@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-957119203
X-GitHub-Login: DerickEddington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to thank you all for working on this and I hope it gets merged.

I have a new Clevo NH55EJQ laptop (from DreamMachines.io) running NixOS 21.05 (soon to be 21.11), and this `tuxedo-control-center` package (currently installed following https://github.com/blitz/tuxedo-nixos#usage) is the only thing I've found that allows control over my laptop's performance profile.  Without it, the CPU GHz, boost, and fan speed were below expected, but with it I'm able to change the profile to achieve maximum performance (or choose a quiet profile).

Tuxedo laptops are (usually? always?) Clevo models (I heard), and I learned from the Arch Linux wiki (I think it was) that the Tuxedo Control Center often works for other Clevos.  There is an official Control Center app for Windows for Clevos that is mentioned in my laptop's User's Manual.  It's great to have something like it for Linux.

I can confirm that, without `prime-select` and `prime-supported`, this `tuxedo-control-center` package still works for CPU and fan control.  My laptop does have an Nvidia dGPU but I haven't gotten into enabling it yet.

I'd be glad to help further test this package if needed (within my limited familiarity with Nix and Electron).
