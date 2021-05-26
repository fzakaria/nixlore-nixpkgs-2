From: "celestefox" <celestefox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Wed, 26 May 2021 14:30:23 +0000
Message-ID: <102547.c848818481@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-848818481
X-GitHub-Login: celestefox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having issues with steam after having switched to pipewire. I used
```nix
let
pw-steam = pkgs.steam.override {
  extraLibraries = pkgs: with pkgs; [
    pipewire
  ];
};
```
and that got rid of the immediate error (about missing `libpipewire`), but it's still not launching and I'm not sure if it's related to pipewire or not. Stuck on "Connecting Steam account" and doesn't make progress.
