From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Thu, 20 Apr 2023 01:14:57 +0000
Message-ID: <227125.c1515576168@nixpkgs.nixlore.dev>
In-Reply-To: <227125@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#issuecomment-1515576168
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution!

First, please add yourself to the maintainer list.
see https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers and git log.

Second, this package is "fishPlugin", so it should be added as `fishPlugins.sdkman-for-fish`.
You also need to register it in `pkgs/shells/fish/plugins/default.nix`.
see, https://nixos.org/manual/nixpkgs/stable/#sec-fish-plugins-pkg

Now you can build this package with `nix-build -A fishPlugins.sdkman-for-fish`.

Also, the binary this plugin downloads probably won't work on NixOS, so something needs to be done.
