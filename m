From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Mon, 22 Mar 2021 19:08:49 +0000
Message-ID: <113716.c804322784@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-804322784
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the best idea is, to introduce an option like `networking.wireless.allowImperativeNetworks` and making it disabled by default. Also introduce a new derivation, something like `wpa_supplicant-ro` (similar to `gui.nix`) and then replace `pkgs.wpa_supplicant` with `pkgs.wpa_supplicant-ro` if `allowImperativeNetworks` is `true`.
