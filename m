From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 05:53:07 +0000
Message-ID: <143937.c955641593@nixpkgs.nixlore.dev>
In-Reply-To: <143937@nixpkgs.nixlore.dev>
References: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955641593
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error can be reproduced locally with `nix-shell -p hydra-unstable --run 'hydra-eval-jobs -I . nixos/release-combined.nix --verbose'`. I am currently bisecting on this.
