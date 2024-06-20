From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb: update.sh fails
Date: Thu, 20 Jun 2024 21:25:55 +0000
Message-ID: <204311.c2181589130@nixpkgs.nixlore.dev>
In-Reply-To: <204311@nixpkgs.nixlore.dev>
References: <204311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204311#issuecomment-2181589130
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it still relevant? I see a different fixable error

Update script for this extension is still broken. The error is different, yes. But issue reported is still there.

> #! nix-shell -i bash -p nix-prefetch-github prefetch-npm-deps bash curl gawk gnugrep gnused jq nix nix-prefetch nix-prefetch-scripts

I found this to get on with error. But still, the extension won't update, maybe because there isn't an upgrade  available.
