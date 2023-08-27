From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Sun, 27 Aug 2023 11:45:26 +0000
Message-ID: <247022.c1694646084@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1694646084
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation now builds. All packages affected by the PR now build on x86_64-linux -- tested with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 247022"`.

Due to changes to `tls-async`, this PR now affects more packages: 31 packages added, 502 packages updated.

 `ocamlPackages.uring` hangs in test phase, but this was because I was running the review on an older kernel (`3.10.0-1160.95.1.el7.x86_64`). It correctly builds on a newer kernel (`6.4.12-arch1-1`).

Kindly review the changes.
