From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Fri, 23 Jan 2026 16:45:13 +0000
Message-ID: <177375.c3791194482@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-3791194482
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some update:
-  it's not very proeminent yet but the `-u` behaviour is at least mentioned here https://nixos.org/manual/nixpkgs/stable/#neovim
-  home-manager master has now a "saner" behavior IMHO, putting plugins in hte expected folder aka $XDG_DATA_HOME and writing to config in $XDG_CONFIG_HOME/nvim/init.lua
