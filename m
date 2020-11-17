From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reproducible setuptools
Date: Tue, 17 Nov 2020 08:45:48 +0000
Message-ID: <104009.c728779726@nixpkgs.nixlore.dev>
In-Reply-To: <104009@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009#issuecomment-728779726
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh `nix-build -A python38Packages.bootstrapped-pip --check` seems to work just fine :+1: Are there more checks you would like me to do?

Someone on IRC mentioned that only `gnutar` exposes the `--mtime` flag (and not `bsdtar`). Do I need to do something special on darwin?
