From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs: Cannot open links from vscode-fhs under KDE Plasma 5
Date: Sun, 06 Feb 2022 20:38:32 +0000
Message-ID: <145354.c1030909701@nixpkgs.nixlore.dev>
In-Reply-To: <145354@nixpkgs.nixlore.dev>
References: <145354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145354#issuecomment-1030909701
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd look into why KIO Client needs the file to be writable. 

I do not experience this issue as I do not use KDE, VSCode opens links fine for me, obeying my xdg settings (and does not need to write to `.desktop` files if it uses that).
