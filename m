From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librsvg seems to override other gdk-pixbuf loaders
Date: Tue, 14 Mar 2023 00:34:08 +0000
Message-ID: <221017.c1467168841@nixpkgs.nixlore.dev>
In-Reply-To: <221017@nixpkgs.nixlore.dev>
References: <221017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221017#issuecomment-1467168841
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reckon changing this https://github.com/NixOS/nixpkgs/blob/a9afcd204122f52cb2d6cbcceb5fbaeeaa4b6411/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh#L14 to `--set-default` would help but may cause other issues (like https://github.com/NixOS/nixpkgs/issues/54278)
