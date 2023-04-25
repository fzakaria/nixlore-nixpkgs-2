From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Tue, 25 Apr 2023 20:51:21 +0000
Message-ID: <227125.c1522399059@nixpkgs.nixlore.dev>
In-Reply-To: <227125@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#issuecomment-1522399059
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p fish fishPlugins.sdkman-for-fish -I nixpkgs=. --run fish`  just uses the `sdkman-for-fish` from my `~/.config/fish` ... but trying a different plugin doesn't seem to get me anywhere either (I tried `z` which I have not installed and the `z` command was not available inside nix-shell).

Testing before it's available in unstable seems to be way above my current nix skills.
