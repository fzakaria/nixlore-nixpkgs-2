From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no linuxKernel.packages.linux_latest
Date: Thu, 12 Oct 2023 09:01:51 +0000
Message-ID: <260636.c1759215989@nixpkgs.nixlore.dev>
In-Reply-To: <260636@nixpkgs.nixlore.dev>
References: <260636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260636#issuecomment-1759215989
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple things:
* Syntax is wrong, it should be `nix repl -f '<nixpkgs>'`
* You'll want to make sure you've updated your channels, and if you have no user channel named `nixpkgs`, you'll want to update the root `nixos` channel.
