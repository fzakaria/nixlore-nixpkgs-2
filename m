From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-03
Date: Wed, 22 Dec 2021 19:59:11 +0000
Message-ID: <148396.c999828961@nixpkgs.nixlore.dev>
In-Reply-To: <148396@nixpkgs.nixlore.dev>
References: <148396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148396#issuecomment-999828961
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, not that particular commit. It only adds two definitions. I think the problem is the LLVM bump. LLVM 11 made this an error. It usually means they neglected to include the `TargetConditionals.h` header.
