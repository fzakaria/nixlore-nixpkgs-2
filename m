From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 SD card image broken on master
Date: Wed, 05 May 2021 18:01:13 +0000
Message-ID: <111683.c832895221@nixpkgs.nixlore.dev>
In-Reply-To: <111683@nixpkgs.nixlore.dev>
References: <111683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111683#issuecomment-832895221
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using an attrset for availableKernelModules would be the solution. But that breaks existing use cases by default, probably.

There might be something coming to handle this issue

 - https://logs.nix.samueldr.com/nixos-dev/2021-05-05#1620236254-1620237510;

But this is a hard problem to *solve correctly* AFAIUI.

I wouldn't like having the bad abstraction any more than the current breakage that I don't like.
