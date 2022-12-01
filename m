From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Thu, 01 Dec 2022 02:46:04 +0000
Message-ID: <197682.c1333080793@nixpkgs.nixlore.dev>
In-Reply-To: <197682@nixpkgs.nixlore.dev>
References: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682#issuecomment-1333080793
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kulabun I had the same issue with the same extension (rust-analyzer). Using your updates:

https://github.com/kulabun/nixconf/blob/6918f0000a6dc6af8e9a7485de29ee935efeaa33/modules/home-manager/vscode/update-extensions.sh#L46

https://github.com/kulabun/nixconf/blob/6918f0000a6dc6af8e9a7485de29ee935efeaa33/modules/home-manager/vscode/default.nix#L21

worked for me. Obviously I'm on linux-x64.
