From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_azure-cli:_2.50.0_=E2=86=92_2.51.0?=
Date: Wed, 09 Aug 2023 22:07:09 +0000
Message-ID: <248187.c1672223467@nixpkgs.nixlore.dev>
In-Reply-To: <248187@nixpkgs.nixlore.dev>
References: <248187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248187#issuecomment-1672223467
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank is there any for me to reproduce the issue locally, Ofborg uses a specific command that is more specific than a `nix-build -A azure-cli` inside the nixpkgs directory ?

I've also seen a little issue for #246367 (probably not related to the Ofborg built failure), the support for Python 3.7 was dropped, it is necessary to have Python 3.8, I will probably make another PR to fix this with the documentation that deprecated Python 3.7

I'm not sure if @jonringer will be able to review this PR, the previous one was reviewed by others reviewers and was merged.
