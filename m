From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickemu: fails w/ "Couldn't find current GLX or EGL context"
Date: Sat, 13 May 2023 12:24:07 +0000
Message-ID: <231561.c1546638257@nixpkgs.nixlore.dev>
In-Reply-To: <231561@nixpkgs.nixlore.dev>
References: <231561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231561#issuecomment-1546638257
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run --override-input nixpkgs nixpkgs/nixos-21.11 --impure github:guibou/nixGL -- quickemu --vm alpine-latest.conf` works.

Thank you very much for the assistance.

I assume this is the expected behaviour and so I'm closing this issue.
