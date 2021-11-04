From: "kili-ilo" <kili-ilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops doesn't build
Date: Thu, 04 Nov 2021 22:58:20 +0000
Message-ID: <138584.c961494606@nixpkgs.nixlore.dev>
In-Reply-To: <138584@nixpkgs.nixlore.dev>
References: <138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138584#issuecomment-961494606
X-GitHub-Login: kili-ilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried these:
- adding the `--pure` flag to the `nix-shell` command... no effect.
- clearing my cache(s) with `sudo rm /Users/jan/.cache/nix/*`... which changed the error to `error: cannot open SQLite database '/Users/jan/.cache/nix/fetcher-cache-v1.sqlite'`. This new error persists even after uninstalling & reinstalling Nix. :(
- `nix-store --init` seems to do nothing.

At least `nix-shell -p sl --run sl` still works :)
