From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode-extensions.live-preview
Date: Fri, 21 Apr 2023 01:34:35 +0000
Message-ID: <227105.c1517134223@nixpkgs.nixlore.dev>
In-Reply-To: <227105@nixpkgs.nixlore.dev>
References: <227105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227105#issuecomment-1517134223
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm another beginner, so maybe what I say below will have a kind of error.

It seems the current vscode-extension hasn't been place on `pkgs/applications/editors/vscode-extensions/`, but place in `pkgs/applications/editors/vscode/extensions/default.nix` and there is a kind of function like `buildVscodeMarketplaceExtensions` to help you 

maybe you can try to look at `pkgs/applications/editors/vscode/extensions/default.nix` commit and check how other commit to it, 
*actually in May original mind, it is not easy to get it and I have no understanding about how vscode-extension work with vscode thus i choose to make a issue about it*
