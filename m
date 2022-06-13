From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Mon, 13 Jun 2022 12:41:14 +0000
Message-ID: <177375.c1153865654@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1153865654
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I was annoyed by this as well. I wanted nvim to source a configuration file, as I use a bunch of dotfiles synchronized across several machines (not all of them Nix). Purity is nice, but I don't see why there shouldn't be a possibility to be impure if we want to. The current behaviour was a barrier to entry in my case.
