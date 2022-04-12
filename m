From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: fix build, add deps
Date: Tue, 12 Apr 2022 20:18:06 +0000
Message-ID: <168406.c1097175302@nixpkgs.nixlore.dev>
In-Reply-To: <168406@nixpkgs.nixlore.dev>
References: <168406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168406#issuecomment-1097175302
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @bcdarwin, this PR would be up your alley. I should have noted above, the current build for pytorch-lightning is broken and fails due to missing dependencies pyDeprecate, torchmetrics, and fsspec, the first two of those needed to be added to nixpkgs.
