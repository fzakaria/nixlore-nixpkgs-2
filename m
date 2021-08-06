From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: increase silent timeout to 14400s (4h)
Date: Fri, 06 Aug 2021 23:12:49 +0000
Message-ID: <129273.c894561090@nixpkgs.nixlore.dev>
In-Reply-To: <129273@nixpkgs.nixlore.dev>
References: <129273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129273#issuecomment-894561090
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its a thing in hydra
https://github.com/NixOS/hydra/blob/429be3ed44e2ddc517d9eb8fb77245751c39e34d/src/hydra-eval-jobs/hydra-eval-jobs.cc#L172

but it hasn't been added here https://github.com/NixOS/nixpkgs/blob/44caf8f371dfbe062c96e3659c77c325365861ee/pkgs/stdenv/generic/check-meta.nix#L203
