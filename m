From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx pdf import not working
Date: Mon, 31 Oct 2022 17:12:13 +0000
Message-ID: <198787.c1297406213@nixpkgs.nixlore.dev>
In-Reply-To: <198787@nixpkgs.nixlore.dev>
References: <198787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198787#issuecomment-1297406213
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it on the current `master` as well as `nixos-unstable`. Both work just fine.
I suspect it has something to do with you runnung `22.05` and using a package from the `unstable` branch. I've seen weird errors when mixing those (e.g. with `pgadmin` [here](https://discourse.nixos.org/t/cant-install-pgadmin4-from-unstable/18068/9)).
