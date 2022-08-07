From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Sun, 07 Aug 2022 19:55:06 +0000
Message-ID: <108984.c1207474585@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1207474585
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @willcohen Oh, yeah, to build this you need to have a Linux builder configured for your Nix daemon. 

Ah, that's unfortunate -- please could you edit [your comment](https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150149700) "So far on my M1 MacBook Pro this flake:" to indicate this requirement, since I've hit this and did not understand the subsequent comments until I had the problem.

Requiring a Linux builder to be configured to allow building the Linux VM from Darwin scuppers my plans to use this. What are new users meant to do if you don't have a Linux builder available? I was hoping to have a configuration I could share with anyone, instruct someone to install ~NixOS~ (edit: nix), and all they'd have to do was build a flake and they'd get a VM. But it seems this isn't possible yet, is that right?
