From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosstool-ng: init at 1.25.0
Date: Mon, 31 Oct 2022 13:32:30 +0000
Message-ID: <198738.c1297097856@nixpkgs.nixlore.dev>
In-Reply-To: <198738@nixpkgs.nixlore.dev>
References: <198738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198738#issuecomment-1297097856
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put toolchains built with crosstool-ng under `crosstoolNgToolchains`, e.g. `nix build -L .#crosstoolNgToolchains.riscv64-unknown-elf`.
