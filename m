From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.60.1 -> 3.69.0
Date: Mon, 05 Jun 2023 06:15:27 +0000
Message-ID: <233138.c1576110297@nixpkgs.nixlore.dev>
In-Reply-To: <233138@nixpkgs.nixlore.dev>
References: <233138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233138#issuecomment-1576110297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `python3Packages.pulumi`
https://hydra.nixos.org/build/222825248
```
error: hash mismatch in fixed-output derivation '/nix/store/irqhcylnhddi8dqvbh61rlj2vzj113pp-pulumi-language-python-3.69.0-go-modules.drv':
         specified: sha256-oXsU4h4CwukJHttYLT7JiW2He8Yq5qAwnxL8+G5FIpc=
            got:    sha256-S8eb2V7ZHhQ0xas+88lwxjL50+22dbyJ0aM60dAtb5k=
```
