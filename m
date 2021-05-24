From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim-qt-unwrapped is not compiling
Date: Mon, 24 May 2021 12:45:54 +0000
Message-ID: <124198.c847017691@nixpkgs.nixlore.dev>
In-Reply-To: <124198@nixpkgs.nixlore.dev>
References: <124198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124198#issuecomment-847017691
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the fix changes the contents of `/etc/nix/nix.conf`, so you need to run `nixos-rebuild switch` before it takes effect.  You can also manually edit the file (replace the symlink by a copy before) and remove the `store-paths =` line.
