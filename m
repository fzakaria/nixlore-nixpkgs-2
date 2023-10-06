From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 06 Oct 2023 19:35:55 +0000
Message-ID: <258614.c1751315686@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751315686
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I disable those tests? Could just skip all on armv7l /s.

Adding an `rm` here should do the trick: https://github.com/NixOS/nixpkgs/blob/67ed3b384e45802cc1760a45a3ea287f685b2b29/pkgs/development/compilers/llvm/17/llvm/default.nix#L203-L211

Though they could fail on i686-linux too
