From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivation/configuration to download game data from Steam?
Date: Sat, 23 Jan 2021 23:28:14 +0000
Message-ID: <110698.c766199159@nixpkgs.nixlore.dev>
In-Reply-To: <110698@nixpkgs.nixlore.dev>
References: <110698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110698#issuecomment-766199159
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be something that should be implemented in Nix itself. Normally we package applications in the https://github.com/NixOS/nixpkgs repository. However, I don't think Valve would appreciate the reverse engineering of their platform, if at all possible. Maybe they provide a CLI that lets you do this *with the official steam implementation itself*? If so, it's possible to do something imperative during system activation, or perhaps in home-manager's activation.
I recommend to research the possibility of installing games via CLI and then work with the steam maintainers on Nixpkgs or perhaps home-manager. Implementing it here is just not feasible.
