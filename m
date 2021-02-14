From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildRustPackage: factor out setting up cargoBuildHook, add maturinBuildHook
Date: Sun, 14 Feb 2021 19:51:27 +0000
Message-ID: <112804.c778831831@nixpkgs.nixlore.dev>
In-Reply-To: <112804@nixpkgs.nixlore.dev>
References: <112804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112804#issuecomment-778831831
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that I made an error -- finding libraries and executables must be done before `checkPhase`. But I'll do a PR for `cargoInstallHook` tomorrow, which also fixes this issue.
