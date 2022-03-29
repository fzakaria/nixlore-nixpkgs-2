From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-wallpapers: init at 1.0
Date: Tue, 29 Mar 2022 22:22:56 +0000
Message-ID: <166269.r925299478@nixpkgs.nixlore.dev>
In-Reply-To: <166269@nixpkgs.nixlore.dev>
References: <166269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166269#pullrequestreview-925299478
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think wallpapers belong as packages inside nixpkgs. Wallpapers increase the closure size of the channels. If you want to manage your wallpapers with nix you should use fetchurl directly from your config or add it as a package to your own personal config since wallpaper don't benefit from the binary cache provided for nixpkgs.

This package will be over 115MB of just `.png` and `.jpg` files...
