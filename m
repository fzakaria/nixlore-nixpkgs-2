From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: add python3Packages.wandb dependency
Date: Wed, 23 Mar 2022 18:07:30 +0000
Message-ID: <165158.c1076657075@nixpkgs.nixlore.dev>
In-Reply-To: <165158@nixpkgs.nixlore.dev>
References: <165158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165158#issuecomment-1076657075
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Hydra is having many of the same issues with the same dependencies on `staging-next`: https://malob.github.io/nix-review-tools-reports/nixpkgs:staging-next/nixpkgs_staging-next_1750665.html

(e.g., `curl` on `x86_64-darwin`)
