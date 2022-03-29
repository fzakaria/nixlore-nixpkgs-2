From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: add python3Packages.wandb dependency
Date: Tue, 29 Mar 2022 05:11:59 +0000
Message-ID: <165158.c1081410802@nixpkgs.nixlore.dev>
In-Reply-To: <165158@nixpkgs.nixlore.dev>
References: <165158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165158#issuecomment-1081410802
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you getting this result? When I run `nixpkgs-review pr 165158` on aarch64-darwin it's starts trying to build hundreds (thousands?) of packages, including everything from coreutils to llvm. Am I missing something?

That sounds right. I've been working on getting this building for a couple of weeks now, and have been running long builds in the background as I've been going to confirm the fixes I've submitted are working on `staging`/`staging-next`.
