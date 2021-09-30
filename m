From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic-2: add desktop item
Date: Thu, 30 Sep 2021 00:37:31 +0000
Message-ID: <139447.c930648732@nixpkgs.nixlore.dev>
In-Reply-To: <139447@nixpkgs.nixlore.dev>
References: <139447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139447#issuecomment-930648732
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's not exposed right now but if nativeBuildInputs was exposed through https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix
To https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/build-fhs-userenv/env.nix#L199
Then it should be possible to use hooks
