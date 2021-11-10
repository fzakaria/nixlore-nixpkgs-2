From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: minor cleanup after review
Date: Wed, 10 Nov 2021 13:34:24 +0000
Message-ID: <144999.c965151906@nixpkgs.nixlore.dev>
In-Reply-To: <144999@nixpkgs.nixlore.dev>
References: <144999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144999#issuecomment-965151906
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just re-built both PRs with `nixpkgs-review pr XXX`, and #144569 works, whereas this one still fails. Maybe there is a "cache" or something I should remove in order to make it build from scratch?
> 
> If it's only me, then nevermind...

Can you check the `/nix/store` hash? Here on my computer, using `master` branch, I have the following for `x86_64-linux` (that hits the Hydra cache so it doesn't build locally unless forced): `/nix/store/3d6x5xkk9hnlg7zl6dxx8ak53k31597q-devilutionx-1.3.0`

I ran the binary and looks fine. It showed one screen asking for the required `diabdat.mpq` or `spawn.mpq` files.
