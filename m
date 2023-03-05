From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Sun, 05 Mar 2023 04:34:27 +0000
Message-ID: <197682.c1454987571@nixpkgs.nixlore.dev>
In-Reply-To: <197682@nixpkgs.nixlore.dev>
References: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682#issuecomment-1454987571
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a small script to help managing this stuff in a JSON blob w/ a supporting Nix expression; I'm sure there are some improvements to be made, but I mainly wanted the ability to share among different platforms without too much frustration.

https://github.com/jkachmar/morioh/blob/01d4d7461b2a1af4c869ec3e1dff18ce8ff916be/config/user/vscode/update.py

Usage example: https://github.com/jkachmar/morioh/blob/main/config/user/vscode/extensions.nix
