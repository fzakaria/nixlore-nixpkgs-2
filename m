From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Sun, 18 Jun 2023 21:56:42 +0000
Message-ID: <238459.c1596280214@nixpkgs.nixlore.dev>
In-Reply-To: <238459@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#issuecomment-1596280214
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer if the application workarounds (lxd, firefox-musl) would not be touched for now, since for example someone could be running a nixos-unstable container or firefox-musl build on a 23.05 stable host :)
