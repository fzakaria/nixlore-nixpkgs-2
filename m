From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: "error: opening directory '/nix/store/.../: Too many open files"
Date: Mon, 13 Mar 2023 14:26:19 +0000
Message-ID: <220990.c1466243885@nixpkgs.nixlore.dev>
In-Reply-To: <220990@nixpkgs.nixlore.dev>
References: <220990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220990#issuecomment-1466243885
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limit the max jobs with `--max-jobs`, don't know if we can bump LimitNOFILE anymore
