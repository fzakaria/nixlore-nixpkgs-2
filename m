From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only disable aligned_alloc for darwin build/host/target platforms
Date: Mon, 01 May 2023 23:53:00 +0000
Message-ID: <226290.c1530601761@nixpkgs.nixlore.dev>
In-Reply-To: <226290@nixpkgs.nixlore.dev>
References: <226290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226290#issuecomment-1530601761
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it only affects cross, it should be enough to just do the inverse of this: https://github.com/NixOS/nixpkgs/blob/120dd6a8032fa2dcf9197b0d49614b07b20581fe/pkgs/development/compilers/gcc/12/default.nix#L72-L74
