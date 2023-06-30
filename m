From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: Fix python script pathname error
Date: Fri, 30 Jun 2023 01:15:49 +0000
Message-ID: <240445.r1506314027@nixpkgs.nixlore.dev>
In-Reply-To: <240445@nixpkgs.nixlore.dev>
References: <240445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240445#pullrequestreview-1506314027
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds without errors except for a `Cannot find module 'json-pointer'`, which also happens during the build in current nixos-unstable and does not hinder the build as a whole, though it might be worth taking a look at that.
Tested with VSCodium from nixos-unstable just now and the python interpreter works, debugging in general also works, and objects are once again being pretty-printed :D
Thanks a lot for the PR

Reviewed-by: hcsch <hcsch@users.noreply.github.com>
