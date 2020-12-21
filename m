From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next with systemd privacy fix
Date: Mon, 21 Dec 2020 08:29:08 +0000
Message-ID: <107086.c748842738@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086#issuecomment-748842738
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation is still broken for darwin (e.g. https://hydra.nixos.org/build/133372669/nixlog/8):
```
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-libffi-3.3.drv-0/libffi-3.3/x86_64-apple-darwin17.7.0':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/83ish70q5ghw48q5g3h9yr9dxjczvxfg-libffi-3.3.drv' failed with exit code 77
```
