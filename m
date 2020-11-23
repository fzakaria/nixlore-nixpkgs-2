From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.4.1 -> 3.6.0
Date: Mon, 23 Nov 2020 20:26:46 +0000
Message-ID: <101628.c732407072@nixpkgs.nixlore.dev>
In-Reply-To: <101628@nixpkgs.nixlore.dev>
References: <101628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101628#issuecomment-732407072
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was debating the value of replacing the build steps with a download of the release artifacts, [similar to what the vscode expression does](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix), as it would certainly simplify the whole thing and make macOS compatibility much easier as well. I'm not sure what the general nixpkgs stance is on those types of expressions, since I suppose it would lose the benefit of tracking build dependencies through Nix.
