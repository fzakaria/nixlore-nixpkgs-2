From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.tamasfe.even-better-toml: 0.9.3 -> 0.14.2
Date: Mon, 22 Nov 2021 02:59:37 +0000
Message-ID: <146839.r812039258@nixpkgs.nixlore.dev>
In-Reply-To: <146839@nixpkgs.nixlore.dev>
References: <146839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146839#pullrequestreview-812039258
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix-build -I nixpkgs=. -E 'with import <nixpkgs> { config = { allowUnfree = true; }; }; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ tamasfe.even-better-toml ]; }'`, looks good to me.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
