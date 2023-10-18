From: "chyunsu3" <chyunsu3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Wed, 18 Oct 2023 06:02:34 +0000
Message-ID: <257752.c1767702771@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1767702771
X-GitHub-Login: chyunsu3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nviets Please update this line
https://github.com/NixOS/nixpkgs/blob/bce262b71a40582567e0ca6128b6fe4564026d0b/pkgs/development/libraries/xgboost/default.nix#L54

to the latest commit hash `b7aafa58987b84fc68976a7b26b65dfc1675f764`. https://github.com/dmlc/xgboost/pull/9684 had two commits, and your branch picked up only one of them.
