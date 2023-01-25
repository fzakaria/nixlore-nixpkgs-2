From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Wed, 25 Jan 2023 17:51:49 +0000
Message-ID: <108984.c1404007473@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1404007473
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how to invoke Apple Virtualization from the command line. Some apple command? UTM? Custom program?

Maybe this could be adapted to our use-case:
https://github.com/Code-Hex/vz/tree/main/example/linux
https://github.com/lima-vm/lima/pull/1155

Another approach might be to mount `/Library/Apple/usr/libexec/oah/RosettaLinux` into QEMU VM, but we have to figure out how to enable [TCO mode](https://threedots.ovh/blog/2022/06/quick-look-at-rosetta-on-linux/).
