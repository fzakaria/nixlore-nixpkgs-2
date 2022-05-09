From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: enable tests
Date: Mon, 09 May 2022 21:47:21 +0000
Message-ID: <166012.c1121615631@nixpkgs.nixlore.dev>
In-Reply-To: <166012@nixpkgs.nixlore.dev>
References: <166012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166012#issuecomment-1121615631
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -L -f default.nix gdal`. The `-L` flag enables logging. Also a `nix log /path/to/drv` is normally shown when a build fails (with the experimental nix command line tools)

`For full logs, run nix log ...`
