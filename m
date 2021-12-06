From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.formats.json` alters integers in options due to use of `jq`
Date: Mon, 06 Dec 2021 05:56:54 +0000
Message-ID: <148824.c986462446@nixpkgs.nixlore.dev>
In-Reply-To: <148824@nixpkgs.nixlore.dev>
References: <148824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148824#issuecomment-986462446
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as an interim solution, i'm using `configFile = pkgs.writeText "config.json" (builtins.toJSON cfg.config);`
