From: "jcszymansk" <jcszymansk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: Allow using presets
Date: Wed, 09 Aug 2023 19:30:35 +0000
Message-ID: <210745.c1672025426@nixpkgs.nixlore.dev>
In-Reply-To: <210745@nixpkgs.nixlore.dev>
References: <210745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210745#issuecomment-1672025426
X-GitHub-Login: jcszymansk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I [approached](https://github.com/jacekszymanski/nur-packages/tree/master/pkgs/starship) this problem by exposing preset TOML files in the Nix store and then simply reading them into Nix with `fromTOML` and then merging them in the config, along with possible user overrides in the config.
