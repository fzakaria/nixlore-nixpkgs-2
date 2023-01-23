From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Mon, 23 Jan 2023 17:31:35 +0000
Message-ID: <108984.c1400720573@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1400720573
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### In case you need more than 3GB of memory for your builder
```sh
# Starts darwin.builder VM with 8GB RAM
QEMU_OPTS="-m 8192" nix run nixpkgs#darwin.builder
```
