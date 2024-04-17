From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 19:53:57 +0000
Message-ID: <230623.c2062104049@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2062104049
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: The way I've been testing it is doing my changes on my M1 Mac in Vscode, pushing to Github, then pulling it to a cloned repo in my UTM NixOS VM then running `nixos-rebuild -I nixpkgs=$PWD switch` inside the local repo.

Probably a better idea to do all of this in a NixOS instance without the Mac.
