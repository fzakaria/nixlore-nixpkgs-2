From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.daohong-emilio.yash: init at 0.2.8
Date: Tue, 08 Mar 2022 16:27:30 +0000
Message-ID: <163348.c1061963503@nixpkgs.nixlore.dev>
In-Reply-To: <163348@nixpkgs.nixlore.dev>
References: <163348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163348#issuecomment-1061963503
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ nix-build --option system aarch64-linux -A vscode-extensions.daohong-emilio.yash
/nix/store/wak1w38n47lw7v4zxkjfvl95h2p2b6ki-vscode-extension-daohong-emilio-yash-0.2.8

$ nix-build --option system x86_64-linux -A vscode-extensions.daohong-emilio.yash
/nix/store/s1hlg7nx2vga5mfcgrfdihda7bw9qr7l-vscode-extension-daohong-emilio-yash-0.2.8
