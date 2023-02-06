From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibtex-tidy: init at 1.8.5
Date: Mon, 06 Feb 2023 04:51:33 +0000
Message-ID: <213590.c1418514626@nixpkgs.nixlore.dev>
In-Reply-To: <213590@nixpkgs.nixlore.dev>
References: <213590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213590#issuecomment-1418514626
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still does not look correct, you should add the desired package to `pkgs/development/node-packages/node-packages.json`, then run `pkgs/development/node-packages/generate.sh` to update `pkgs/development/node-packages/node-packages.nix`
