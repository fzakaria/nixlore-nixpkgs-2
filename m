From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] RFC: nixos/release: Make aarch64-linux a supported system again
Date: Wed, 12 Oct 2022 06:08:43 +0000
Message-ID: <193600.c1275640082@nixpkgs.nixlore.dev>
In-Reply-To: <193600@nixpkgs.nixlore.dev>
References: <193600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193600#issuecomment-1275640082
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized a bit late, but... I think the worst about this PR are concerns about evaluation performance on Hydra.  (I don't consider that a deal-breaker, though.)  The evals including many NixOS tests are expensive and while we've apparently solved memory issues, eval now took more than an hour: https://hydra.nixos.org/eval/1783395
