From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscx/ms-vsliveshare-vsliveshare: 1.0.4673 -> 1.0.4836
Date: Wed, 15 Sep 2021 09:40:15 +0000
Message-ID: <137946.r754895989@nixpkgs.nixlore.dev>
In-Reply-To: <137946@nixpkgs.nixlore.dev>
References: <137946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137946#pullrequestreview-754895989
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix-build -I nixpkgs=. -E 'with import <nixpkgs> {config={allowUnfree = true;};}; vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ms-vsliveshare.vsliveshare];}'`, I think things work, thank you!

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
