From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: set nixpkgs.pkgs instead of _module.args.pkgs
Date: Mon, 09 Oct 2023 21:50:34 +0000
Message-ID: <259797.c1753930937@nixpkgs.nixlore.dev>
In-Reply-To: <259797@nixpkgs.nixlore.dev>
References: <259797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259797#issuecomment-1753930937
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `withExtraArgs` stuff still works fine for me, though I'm not super convinced we should be propagating `pkgs` like that - it's probably a better idea to (eventually) plumb the final pkgs to `toplevel.config.pkgs` or whatever and then make `toplevel.pkgs` an alias for that.
