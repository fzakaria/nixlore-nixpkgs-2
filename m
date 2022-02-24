From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nano: replace with script using GNU expect
Date: Thu, 24 Feb 2022 19:58:52 +0000
Message-ID: <161707.c1050212284@nixpkgs.nixlore.dev>
In-Reply-To: <161707@nixpkgs.nixlore.dev>
References: <161707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161707#issuecomment-1050212284
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On macos 10.15
> 
> ```
> building '/nix/store/9wh82d4kmxz3x1kfvimkrfr69c302vxh-nano-test-expect.drv'...
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 4: spawn: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 5: expect: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 8: send: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 9: expect: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 12: send: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 13: expect: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 16: send: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 17: expect: command not found
> /nix/store/vg05ysldddwcfxsp0yiw8xzsi4f0kfm4-expect-script/bin/expect-script: line 20: send: command not found
> grep: /tmp/file.txt: No such file or directory
> ```

wait... what's happening here? Does macos not support shebangs? (I'm guessing it does, but I can't really properly debug this without a macos box)
