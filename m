From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross bootstrapping logic fixes benefitting llvmPackages
Date: Tue, 17 Jan 2023 11:45:17 +0000
Message-ID: <153790.c1385302458@nixpkgs.nixlore.dev>
In-Reply-To: <153790@nixpkgs.nixlore.dev>
References: <153790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153790#issuecomment-1385302458
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this PR, `pkgsLLVM.llvmPackages_5` and `pkgsLLVM.llvmPackages_6` don't eval, because they don't have `clangUseLLVM`.
