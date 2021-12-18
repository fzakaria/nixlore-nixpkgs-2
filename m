From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Sat, 18 Dec 2021 15:07:08 +0000
Message-ID: <138940.c997215224@nixpkgs.nixlore.dev>
In-Reply-To: <138940@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#issuecomment-997215224
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `pythonPath` is deprecated https://github.com/NixOS/nixpkgs/blob/e0f466e9ffef37e2d97e6135df17814fe4fe82ca/pkgs/development/interpreters/python/mk-python-derivation.nix#L46-L47
Shouldn't it be replaced with `propagatedBuildInputs`?
