From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] graalvmXX-ee: remove; graalvmXX-ce: remove Ruby/Python/WASM support
Date: Fri, 15 Apr 2022 21:08:19 +0000
Message-ID: <168816.c1100395787@nixpkgs.nixlore.dev>
In-Reply-To: <168816@nixpkgs.nixlore.dev>
References: <168816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168816#issuecomment-1100395787
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really like the cleanup👍🏼.
> 
> I remember that the native-image worked on aarch64-linux in my vm in my last pr. I will test that tomorrow and if it still works I guess we can enable that again.

Well, at least when I tried via QEMU emulation mode it didn't work.

The strange thing is that I only get this issue in `graalvm17-ce`. `graalvm11-ce` works fine.
