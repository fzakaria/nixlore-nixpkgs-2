From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.angular.ng-template: 12.1.2 -> 12.2.0
Date: Tue, 21 Sep 2021 02:30:56 +0000
Message-ID: <138346.r759250178@nixpkgs.nixlore.dev>
In-Reply-To: <138346@nixpkgs.nixlore.dev>
References: <138346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138346#pullrequestreview-759250178
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix-build -I nixpkgs=. -E 'with import <nixpkgs> {config={allowUnfree = true;};}; vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ angular.ng-template ];}`, build result looks good.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
