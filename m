From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: install systemd files
Date: Wed, 17 Feb 2021 06:16:59 +0000
Message-ID: <113045.c780330173@nixpkgs.nixlore.dev>
In-Reply-To: <113045@nixpkgs.nixlore.dev>
References: <113045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113045#issuecomment-780330173
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should patch the `ExecStart` bit as it currently refers to `/usr/bin/podman`.

https://github.com/NixOS/nixpkgs/blob/bf11a28bd3abc5fdd6e830bceff7dd06daa72d73/nixos/modules/virtualisation/podman.nix#L111

@peterhoeg Do you mean it isn't working or you want to have a patch instead?
