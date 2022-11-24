From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb: build fails on aarch64-darwin
Date: Thu, 24 Nov 2022 17:14:46 +0000
Message-ID: <202507.c1326700351@nixpkgs.nixlore.dev>
In-Reply-To: <202507@nixpkgs.nixlore.dev>
References: <202507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202507#issuecomment-1326700351
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding `export HOME=$TMPDIR` in preBuild should fix it
