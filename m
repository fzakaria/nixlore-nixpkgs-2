From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Tue, 10 Sep 2024 17:55:40 +0000
Message-ID: <137168.c2341609927@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-2341609927
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason the set of necessary modules for evaluation != the set of modules needed for a proper system.

For eval this is currently all you need, more or less:
https://github.com/eclairevoyant/nix-templates/blob/main/nixos/flake.nix#L12-L22

What you mean by the "set of modules needed for a _proper_ system" is unclear here.
(I'm also unclear on how that related to this issue.)
