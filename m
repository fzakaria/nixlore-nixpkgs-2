From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Wed, 27 Jan 2021 22:43:59 +0000
Message-ID: <110762.c768627649@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#issuecomment-768627649
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse the reason being that most shell plugins contain the script to be `source`d in several non standard locaation and often one need to look at the specific nix file. My approach instead is as easy as environment.systemPackages.
I've also pushed some changes to packages so that they can use the new framework.
