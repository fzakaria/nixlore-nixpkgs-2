From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 1.5.0 -> 2.0.0
Date: Thu, 14 Jul 2022 06:43:57 +0000
Message-ID: <181440.r1038369195@nixpkgs.nixlore.dev>
In-Reply-To: <181440@nixpkgs.nixlore.dev>
References: <181440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181440#pullrequestreview-1038369195
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
+ nixpkgs=github:kilianar/nixpkgs/alejandra-2.0.0

+ nix build --system x86_64-linux --print-out-paths github:kilianar/nixpkgs/alejandra-2.0.0#alejandra github:kilianar/nixpkgs/alejandra-2.0.0#pkgsStatic.alejandra github:kilianar/nixpkgs/alejandra-2.0.0#pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra github:kilianar/nixpkgs/alejandra-2.0.0#pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra github:kilianar/nixpkgs/alejandra-2.0.0#pkgsCross.gnu32.pkgsStatic.alejandra github:kilianar/nixpkgs/alejandra-2.0.0#pkgsCross.raspberryPi.pkgsStatic.alejandra github:kilianar/nixpkgs/alejandra-2.0.0#vscode-extensions.kamadorueda.alejandra
/nix/store/p5jjbq7rqap10m79c7d11fjw7292pvg1-alejandra-2.0.0
/nix/store/w9sdxhccrqq2k5ld1pg9gvib53j8a1px-alejandra-static-aarch64-unknown-linux-musl-2.0.0
/nix/store/yhlrdkc3fa4kd17ql2h71ja78i2dnm5g-alejandra-static-armv6l-unknown-linux-musleabihf-2.0.0
/nix/store/6myhacn1drsdq7nq8sznl005z8xi9217-alejandra-static-armv7l-unknown-linux-musleabihf-2.0.0
/nix/store/hh6kgmrw896i297a95fn8a8ga6fpvj7k-alejandra-static-i686-unknown-linux-musl-2.0.0
/nix/store/q8ly8k1fmnxnwnk85pj95444qn9fll9m-alejandra-static-x86_64-unknown-linux-musl-2.0.0
/nix/store/imprj2r8jcf711jxq3wm7zf847lc0cjm-vscode-extension-kamadorueda-alejandra-1.0.0

+ nix build --system aarch64-linux --print-out-paths github:kilianar/nixpkgs/alejandra-2.0.0#alejandra github:kilianar/nixpkgs/alejandra-2.0.0#vscode-extensions.kamadorueda.alejandra
/nix/store/26jhnwv5y46r48bx2j2gnpf0bf736x1w-alejandra-2.0.0
/nix/store/hzb12flna2mms820yc4iq07lc2pbjdzz-vscode-extension-kamadorueda-alejandra-1.0.0
```

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
