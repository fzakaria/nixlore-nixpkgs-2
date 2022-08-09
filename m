From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.0.1 WIP
Date: Tue, 09 Aug 2022 17:27:05 +0000
Message-ID: <185420.c1209662102@nixpkgs.nixlore.dev>
In-Reply-To: <185420@nixpkgs.nixlore.dev>
References: <185420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185420#issuecomment-1209662102
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to get this to build on my system due to the following error: 
```
error: Function called without required argument "libadwaita-beta" at /home/fedx/Code/nixpkgs/pkgs/applications/audio/zrythm/default.nix:59
``` 
Do you plan on packaging libadwaita-beta as well, or including that as a dependency in the nix build file?
