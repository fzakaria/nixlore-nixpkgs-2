From: "Rasphino" <Rasphino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb: build fails on aarch64-darwin
Date: Fri, 25 Nov 2022 07:51:41 +0000
Message-ID: <202507.c1327123024@nixpkgs.nixlore.dev>
In-Reply-To: <202507@nixpkgs.nixlore.dev>
References: <202507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202507#issuecomment-1327123024
X-GitHub-Login: Rasphino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding `export HOME=$TMPDIR` in preBuild should fix it

Thanks! This works!
