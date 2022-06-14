From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Tue, 14 Jun 2022 13:12:08 +0000
Message-ID: <177632.c1155167874@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1155167874
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
> which gopls
/nix/store/sbi3zrg9h4ik0aci6d2wbqif8skwa23g-gopls-0.8.4/bin/gopls

> file $(which gopls)
/nix/store/sbi3zrg9h4ik0aci6d2wbqif8skwa23g-gopls-0.8.4/bin/gopls: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamicall
y linked, interpreter /nix/store/fz33c1mfi2krpg1lwzizfw28kj705yg0-glibc-2.34-210/lib/ld-linux-x86-64.so.2, Go BuildID=lMqRYihlEr0n
5Y8uaH-C/jJSgXPAEN4D-L3AnGUNN/Yat0zj3QOjI43Ooah3bF/oigJ1siUX9Wl-And8ilC, not stripped
```
