From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: support --no-root-password
Date: Mon, 22 Nov 2021 20:12:47 +0000
Message-ID: <140512.c975880661@nixpkgs.nixlore.dev>
In-Reply-To: <140512@nixpkgs.nixlore.dev>
References: <140512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140512#issuecomment-975880661
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be also useful to update `nixos/doc/manual/man-nixos-install.xml`.

done and tested `nix build ".#nixos-install-tools" && manpath=$(chase result)/share/man man nixos-install`
