From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Tue, 29 Dec 2020 17:07:46 +0000
Message-ID: <107834.c752164005@nixpkgs.nixlore.dev>
In-Reply-To: <107834@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#issuecomment-752164005
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good to add documentation on how to add/use these plugins.
I can't figure how to use them: either with adding `fishPlugins.something` to `environment.systemPackages` or a nix-shell fish doesn't seems to find them, even with `programs.fish.vendor.config.enable = true`.
