From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `graph-cli` crashes at runtime
Date: Sun, 26 Feb 2023 18:40:14 +0000
Message-ID: <215079.c1445431792@nixpkgs.nixlore.dev>
In-Reply-To: <215079@nixpkgs.nixlore.dev>
References: <215079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215079#issuecomment-1445431792
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly, python executables need to be wrapped manually like `postInstall = ''wrapQtApp "$out/bin/coolapp"''`
