From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Mon, 05 Jun 2023 13:17:56 +0000
Message-ID: <234859.c1576788441@nixpkgs.nixlore.dev>
In-Reply-To: <234859@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#issuecomment-1576788441
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I fixed the cctools ≠ cctools-port issue. I’m not sure using `rec` was the right approach, but neither `self.cctools-port` nor `pkgs.targetPackages.darwin.cctools-port` is the same as the cctools-port that’s created directly by `callPackage`.
