From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.llfuse: 1.3.6 -> 1.3.8, fix tests
Date: Mon, 07 Dec 2020 20:37:44 +0000
Message-ID: <106279.r546516201@nixpkgs.nixlore.dev>
In-Reply-To: <106279@nixpkgs.nixlore.dev>
References: <106279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106279#pullrequestreview-546516201
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, tested borg and it works fine.

Result of `nixpkgs-review pr 106279` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- s3ql

  4 packages built:

- borgbackup
- python37Packages.llfuse
- python38Packages.llfuse
- python39Packages.llfuse

`s3ql` was already broken, so not a regression.

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
