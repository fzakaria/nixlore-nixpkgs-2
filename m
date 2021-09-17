From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Fri, 17 Sep 2021 19:35:34 +0000
Message-ID: <94032.c922034472@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-922034472
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, in the derivation create a symlink like `ln -s /var/resolve/log $out/log`, and then create  the folder `/var/resolve/log`, either manually or via a script. That way, resolve will run from inside the nix store, it's just that `/nix/store/…resolve…/log` will point to a writable path.
