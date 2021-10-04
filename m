From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs say lustrate "won't touch", but it duplicates
Date: Mon, 04 Oct 2021 20:55:02 +0000
Message-ID: <140385.c933847420@nixpkgs.nixlore.dev>
In-Reply-To: <140385@nixpkgs.nixlore.dev>
References: <140385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140385#issuecomment-933847420
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more concern is that `cp` might have merged directories whereas `mv` would clash if a directory was already there. I think that's probably OK since there should be almost nothing there but maybe we should think about what this implies for instance if the `NIXOS_LUSTRATE` list contains both `/etc/nixos` and `/etc/nixos/configuration.nix`.
