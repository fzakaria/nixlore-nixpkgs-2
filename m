From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slock: make the package configurable
Date: Wed, 15 Jul 2020 12:25:18 +0000
Message-ID: <93163.c658736730@nixpkgs.nixlore.dev>
In-Reply-To: <93163@nixpkgs.nixlore.dev>
References: <93163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93163#issuecomment-658736730
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse, Thanks for the review!!
Yes, I have my customized `slock`, but I would like to add `package` option.
If we have `package` option, we would not need to add another config module overlay like `nixos/modules/program/slock.nix`.
