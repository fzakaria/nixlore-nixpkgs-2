From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.pkief.material-product-icons: init at 1.1.1
Date: Tue, 11 Jan 2022 09:12:25 +0000
Message-ID: <154430.r848876250@nixpkgs.nixlore.dev>
In-Reply-To: <154430@nixpkgs.nixlore.dev>
References: <154430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154430#pullrequestreview-848876250
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, tested with `nix-build -I nixpkgs=. -E 'with import <nixpkgs> { config= { allowUnfree = true; }; }; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ pkief.material-product-icons ]; }'`, welcome!

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
