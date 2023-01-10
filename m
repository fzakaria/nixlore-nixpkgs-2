From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Tue, 10 Jan 2023 15:13:00 +0000
Message-ID: <209371.c1377422968@nixpkgs.nixlore.dev>
In-Reply-To: <209371@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#issuecomment-1377422968
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now it's only done in nix builds which use genericBuild (no nix-shell)
