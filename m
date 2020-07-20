From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontpreview: init at 1.0.6
Date: Mon, 20 Jul 2020 16:32:45 +0000
Message-ID: <93535.c661160983@nixpkgs.nixlore.dev>
In-Reply-To: <93535@nixpkgs.nixlore.dev>
References: <93535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93535#issuecomment-661160983
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an implicit dependency on `getopt` (thus `util-linux`):
> 
> ```
> $ wrapit `realpath results/fontpreview/bin/fontpreview`
> /nix/store/xkr30dknc388z82r5zi9fyyas0386v1b-fontpreview-1.0.6/bin/.fontpreview-wrapped: line 167: getopt: command not found
> ```

Thanks, I introduced the `getopt` package as a dependency.
