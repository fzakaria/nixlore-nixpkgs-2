From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.emmet-ls: init at 0.3.0
Date: Mon, 17 Apr 2023 11:02:22 +0000
Message-ID: <178737.c1511133043@nixpkgs.nixlore.dev>
In-Reply-To: <178737@nixpkgs.nixlore.dev>
References: <178737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178737#issuecomment-1511133043
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be with this https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json#L284 because there was a refactor of vscode-extensions (#221878) which made the path change from `../../applications/editors/vscode/extensions/rust-analyzer/build-deps` to `../../applications/editors/vscode/extensions/rust-lang.rust-analyzer/build-deps`
