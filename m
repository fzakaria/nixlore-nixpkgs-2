From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: init at 0.6.0
Date: Thu, 08 Jun 2023 03:58:04 +0000
Message-ID: <232891.c1581854706@nixpkgs.nixlore.dev>
In-Reply-To: <232891@nixpkgs.nixlore.dev>
References: <232891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232891#issuecomment-1581854706
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been renamed to openobserve. However I am getting the following error on the latest release - 
```
cargo-vendor-dir> ln: failed to create symbolic link '/nix/store/r5d9y3pj7x0r416nsq43cv66gznp1arz-cargo-vendor-dir/vrl-0.4.0/mwlqgianlq2dxks73dm7h472v5m4vr6z-vrl-0.4.0': Permission denied
error: builder for '/nix/store/rpv8ihchbk1wcmf89wdh5a5b7dw0xzl4-cargo-vendor-dir.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/r5d9y3pj7x0r416nsq43cv66gznp1arz-cargo-vendor-dir/vrl-0.4.0/mwlqgianlq2dxks73dm7h472v5m4vr6z-vrl-0.4.0': Permission denied
       For full logs, run 'nix log /nix/store/rpv8ihchbk1wcmf89wdh5a5b7dw0xzl4-cargo-vendor-dir.drv'.
error: 1 dependencies of derivation '/nix/store/jks4gv9gylivlk6fkpkrf4xhhxpmx47r-openobserve-0.4.7.drv' failed to build
```
