From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode cannot open zsh integrated terminal
Date: Wed, 24 Aug 2022 18:19:15 +0000
Message-ID: <181610.c1226075043@nixpkgs.nixlore.dev>
In-Reply-To: <181610@nixpkgs.nixlore.dev>
References: <181610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181610#issuecomment-1226075043
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can temporarily open a terminal by:

1. Kill the terminal
2. `rm -rf /tmp/vscode-zsh` (if you are Linux)
3. Reopen the terminal (Ctrl + `)

I thought about submitting a patch to vscode to delete the destination file before copying, something like `rm -f`. Maybe we can also fix file permissions during the build process of nix package.
