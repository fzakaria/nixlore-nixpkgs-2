From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Tue, 20 Jun 2023 12:17:49 +0000
Message-ID: <238739.c1598664859@nixpkgs.nixlore.dev>
In-Reply-To: <238739@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#issuecomment-1598664859
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the crash. In `nix-shell -p hydra-unstable`, `hydra-eval-jobs '<nixpkgs/pkgs/top-level/release.nix>' -I nixpkgs=https://github.com/apfelkuchen6/nixpkgs/archive/refs/heads/texlive-licenses.zip` dies with `child process (2378940) killed by signal=11`. This no longer happens with this PR.

So I think this should be fine now.
