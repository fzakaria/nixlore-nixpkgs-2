From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: enable some basic tests
Date: Sun, 07 Nov 2021 01:50:35 +0000
Message-ID: <144946.c962538063@nixpkgs.nixlore.dev>
In-Reply-To: <144946@nixpkgs.nixlore.dev>
References: <144946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144946#issuecomment-962538063
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lol

```
Unexpected error in unix_listen_saddr() at ../util/qemu-sockets.c:933:
UNIX socket path '/private/tmp/nix-build-qemu-host-cpu-only-for-vm-tests-6.1.0.drv-0/qemu-test_acpi_q35_tcg_tis.OV8RC1/sock' is too long
```

:scratch-head: That's going to be a fun one to work around
