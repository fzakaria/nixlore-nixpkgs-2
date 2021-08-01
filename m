From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Sun, 01 Aug 2021 21:34:32 +0000
Message-ID: <130561.c890590410@nixpkgs.nixlore.dev>
In-Reply-To: <130561@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#issuecomment-890590410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would something like this work for deltachat? https://github.com/NixOS/nixpkgs/pull/131502/files#diff-b01429248f53af2ccb5c200a3af1c8ecdbabea7a0c4aadc43cbcb090a6cd03d7L8

Thanks for the suggestion. I'm using it now but am still missing an update script. Such a script could remove some unnessecary dependencies from `package.json` so even fewer lines are added to `pkgs/development/node-packages/node-packages.nix`.
