From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millet: 0.12.8 -> 0.12.9
Date: Thu, 03 Aug 2023 22:00:33 +0000
Message-ID: <246914.c1664697437@nixpkgs.nixlore.dev>
In-Reply-To: <246914@nixpkgs.nixlore.dev>
References: <246914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246914#issuecomment-1664697437
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/qrzi4l7an01kq4lybbkx03hxdz1cl9yq-source.drv':
         specified: sha256-iMVZ4qFUaoLy+luGjpOLcMo04lSP2/g6dNcuQRVk0/k=
            got:    sha256-PGB5sgYxiXYTj6O9SY/druDpNCf4O8HsivT8zhJM62M=
error: 1 dependencies of derivation '/nix/store/dsl9cx67ki6hdwpv72v2nnxb93irfhrl-millet-0.12.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7g7681d2frbmf4c8bifkhi8vs1wai6vx-vscode-extension-azdavis-Millet-0.12.5.drv' failed to build
error: 2 dependencies of derivation '/nix/store/a529kpc3i91000c5h08w0lv34yg6dkgk-review-shell.drv' failed to build
```

seems like the hash changed upstream, they probably did a force push
