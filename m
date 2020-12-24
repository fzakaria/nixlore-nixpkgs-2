From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 24 Dec 2020 22:49:00 +0000
Message-ID: <101071.c751126830@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-751126830
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose` and it finished successfully after 4.5 hours.
Building a system fails as @bqv pointed out as `apparmor-parser-3.0.0` fails to build.
