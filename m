From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop (electron) audio not working with PipeWire
Date: Wed, 24 Nov 2021 01:07:16 +0000
Message-ID: <146887.c977351209@nixpkgs.nixlore.dev>
In-Reply-To: <146887@nixpkgs.nixlore.dev>
References: <146887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146887#issuecomment-977351209
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PipeWire isn't tied to Wayland, you can try it out with the instructions from https://nixos.wiki/wiki/PipeWire 
If you run into problems check with the status tracking issue: #102547 

If you have explicitly enabled pulseaudio or JACK daemons remember to disable them as PipeWire provides emulation layers for both.
