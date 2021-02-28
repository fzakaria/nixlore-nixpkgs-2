From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor-browser: 404 error when downloading the source
Date: Sun, 28 Feb 2021 19:27:00 +0000
Message-ID: <114643.c787507838@nixpkgs.nixlore.dev>
In-Reply-To: <114643@nixpkgs.nixlore.dev>
References: <114643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114643#issuecomment-787507838
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caching via Hydra is disabled here: https://github.com/NixOS/nixpkgs/blob/bdfd50116a9022e1188c1e6a4fe5767bbf65f6e6/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix#L408
This is most likely done because of security concerns.
