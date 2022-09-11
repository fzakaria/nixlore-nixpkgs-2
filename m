From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.sway: add a package option
Date: Sun, 11 Sep 2022 17:25:41 +0000
Message-ID: <185157.c1243007805@nixpkgs.nixlore.dev>
In-Reply-To: <185157@nixpkgs.nixlore.dev>
References: <185157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185157#issuecomment-1243007805
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wants this.
Currently we cannot correctly reference the path of `swaymsg` which lies inside `sway` package. Using `pkgs.sway` would introduce two sway derivation which is also suboptimal (unless I applies the same special default overrides to it). There are also some situations where relying on `PATH` is not feasible or not a good idea, like in config files or scripts.
