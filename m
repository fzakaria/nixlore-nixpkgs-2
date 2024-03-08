From: "dsharp-pivotal" <dsharp-pivotal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Fri, 08 Mar 2024 00:21:15 +0000
Message-ID: <243671.c1984829565@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1984829565
X-GitHub-Login: dsharp-pivotal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I gave both your release-23.11 branch and #290122 a spin and they seem to work.

I'm new to NixOS; this is how I figured out to test:
`nixos-rebuild -I nixpkgs=https://github.com/FriedrichAltheide/nixpkgs/archive/refs/heads/release-23.11-virtualboxGuestAdditionsFixes.tar.gz switch`
or:
`nixos-rebuild -I nixpkgs=https://github.com/FriedrichAltheide/nixpkgs/archive/refs/heads/virtualbox-guest-additions-fixes.tar.gz switch`
Not sure if there's a better or more targeted way to test.

x86_64 Linux guest, Windows host. Virtualbox 7.0.14
