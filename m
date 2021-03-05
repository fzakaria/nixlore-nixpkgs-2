From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile aarch64 images on x86_64 with qemu aarch64 binfmt and flake master
Date: Fri, 05 Mar 2021 17:39:10 +0000
Message-ID: <110540.c791574001@nixpkgs.nixlore.dev>
In-Reply-To: <110540@nixpkgs.nixlore.dev>
References: <110540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110540#issuecomment-791574001
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered a very similar thing again:
```
builder for '/nix/store/gmbmn3pk03jndj0bifzk49xyq0xsl2bi-linux-5.4.100-modules.drv' failed with exit code 127; last 1 log lines:
  /run/binfmt/aarch64-linux: line 2: /nix/store/jvw1blbra9hyy3pakjw5qzsib9dx114p-qemu-5.2.0/bin/qemu-aarch64: No such file or directory
```
