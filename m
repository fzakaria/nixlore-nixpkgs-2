From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Sun, 02 Jan 2022 21:57:52 +0000
Message-ID: <152069.r842446933@nixpkgs.nixlore.dev>
In-Reply-To: <152069@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#pullrequestreview-842446933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`seafdav` shouldn't be in `pythonPackages`, so put it in `all-packages.nix` and move the expression to an appropriate directory
