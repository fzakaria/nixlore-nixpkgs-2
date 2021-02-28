From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoBuildHook: do not use when buildPhase is set
Date: Sun, 28 Feb 2021 15:21:56 +0000
Message-ID: <114669.c787469063@nixpkgs.nixlore.dev>
In-Reply-To: <114669@nixpkgs.nixlore.dev>
References: <114669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114669#issuecomment-787469063
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares I think this change make sense, but I think we're agreed on that packages like `gnome-tour` and `fractal` should add `rustc` and `cargo` to `nativeBuildInputs`, the meson files try to do this anyway, and just use `cargoSetupHook`. We were only hacking around to just use it for setup anyway (IIRC).
