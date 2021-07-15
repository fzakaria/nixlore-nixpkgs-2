From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.0.18 -> 10.5
Date: Thu, 15 Jul 2021 21:36:38 +0000
Message-ID: <130085.c881029052@nixpkgs.nixlore.dev>
In-Reply-To: <130085@nixpkgs.nixlore.dev>
References: <130085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130085#issuecomment-881029052
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not use `~/.config/`?

TBB by default uses `$XDG_DATA_HOME` for both the browser profile and Tor configuration data, so we try to mirror the expected directory structure:
https://github.com/NixOS/nixpkgs/blob/3693431b71f85da5b7237feec1d4389cd2483495/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix#L268-L293
