From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.streetsidesoftware.code-spell-checker: 2.1.5 -> 2.1.7
Date: Wed, 02 Mar 2022 15:22:10 +0000
Message-ID: <162492.c1057051672@nixpkgs.nixlore.dev>
In-Reply-To: <162492@nixpkgs.nixlore.dev>
References: <162492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162492#issuecomment-1057051672
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix-build -I nixpkgs=. -E 'with import <nixpkgs> { config= { allowUnfree = true; }; }; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ streetsidesoftware.code-spell-checker ]; }'`, works for me.
