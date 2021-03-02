From: "Olical" <Olical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress 0.47.04 -> 0.47.05
Date: Tue, 02 Mar 2021 19:16:58 +0000
Message-ID: <112698.c789148888@nixpkgs.nixlore.dev>
In-Reply-To: <112698@nixpkgs.nixlore.dev>
References: <112698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112698#issuecomment-789148888
X-GitHub-Login: Olical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked out the Dwarf Therapist crash! I needed to use the qt `mkDerivation` as opposed to the `stdenv` one! Just like this https://github.com/NixOS/nixpkgs/pull/96184 which I _think_ is related to the issues mentioned at the bottom of this page https://nixos.wiki/wiki/Qt

I hope that helps future people! Strike the Earth!

Now everything seems to be working for me but in one super commit since everything in here seems to depend on each other... submitting PR now!

My working copy for those that wish to get access to this ASAP: https://github.com/Olical/nixpkgs/tree/dwarf-fortress-0.47.05
