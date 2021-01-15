From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run ...` error: unfree license, but no option to allow unfree
Date: Fri, 15 Jan 2021 03:39:29 +0000
Message-ID: <109421.c760624566@nixpkgs.nixlore.dev>
In-Reply-To: <109421@nixpkgs.nixlore.dev>
References: <109421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109421#issuecomment-760624566
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have set `{ nixpkgs.config.allowUnfree = true; }` without effect.

And I tried to set `{ allowUnfree = true; }` in *~/.config/nixpkgs/config.nix*, to no avail.
