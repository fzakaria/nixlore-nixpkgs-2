From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: agda, nixos/tests/agda: LLVM error on aarch64-linux
Date: Wed, 03 Feb 2021 12:05:03 +0000
Message-ID: <111738.c772459289@nixpkgs.nixlore.dev>
In-Reply-To: <111738@nixpkgs.nixlore.dev>
References: <111738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111738#issuecomment-772459289
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I add myself to trusted users and execute the same command (with or without `--sandbox`), I get:

```
building '/nix/store/qn5r3sdski7j47hzwa64bl2l8iqijns4-append-initrd-secrets.drv'...
while setting up the build environment: executing '/nix/store/83zszzf9h5zrgaasga0wwm4jnpby4i1z-bash-4.4-p23/bin/bash': Exec format error
while setting up the build environment: executing '/nix/store/83zszzf9h5zrgaasga0wwm4jnpby4i1z-bash-4.4-p23/bin/bash': Exec format error
builder for '/nix/store/qn5r3sdski7j47hzwa64bl2l8iqijns4-append-initrd-secrets.drv' failed with exit code 1
builder for '/nix/store/w6wf7h1cqam1vy3jma072iz6lic072m0-hello-world.drv' failed with exit code 1
cannot build derivation '/nix/store/nmf13vw5l5k62k9h6cfqmh7bmfhs0lfj-nixos-test-driver-agda.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kr605yh3vrhjlzvz2bs6qm3fjqr4227b-vm-test-run-agda.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kr605yh3vrhjlzvz2bs6qm3fjqr4227b-vm-test-run-agda.drv' failed
```

I think the misunderstanding here is that I don't need the build architecture to be `aarch64-linux`, only the VM architecture.
