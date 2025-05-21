From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Houdini 19.5.569` license server not installed
Date: Wed, 21 May 2025 10:21:24 +0000
Message-ID: <251551.c2897422992@nixpkgs.nixlore.dev>
In-Reply-To: <251551@nixpkgs.nixlore.dev>
References: <251551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251551#issuecomment-2897422992
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at https://github.com/pedohorse/houdini-nix?tab=readme-ov-file#on-sesinetd for how to get it working. I'm not sure how best to that in the context of nixpkgs though. Add a module to nixos for the directory setup? Create a systemd script for the license server?
