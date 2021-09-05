From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.enable makes neovim unable to read configurations.
Date: Sun, 05 Sep 2021 08:45:48 +0000
Message-ID: <134617.c913111625@nixpkgs.nixlore.dev>
In-Reply-To: <134617@nixpkgs.nixlore.dev>
References: <134617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134617#issuecomment-913111625
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the vim configuration be part of `configuation.nix`? Having programs read .config files in the home directory doesn't really feel like a nix way. I am not 100% sure this is the case, but that is my guess. Check out this page https://nixos.wiki/wiki/Vim
