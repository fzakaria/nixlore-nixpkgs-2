From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run ...` error: unfree license, but no option to allow unfree
Date: Fri, 15 Jan 2021 03:50:16 +0000
Message-ID: <109421.c760627410@nixpkgs.nixlore.dev>
In-Reply-To: <109421@nixpkgs.nixlore.dev>
References: <109421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109421#issuecomment-760627410
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`~/.config/nixpkgs/config.nix` _should_ apply for `nix run`, but just in case you can set the environment variable `NIXPKGS_ALLOW_UNFREE=1` and try again. If this works, we can maybe investigate further why `~/.config/nixpkgs/config.nix` didn't work.
