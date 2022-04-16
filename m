From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logrotate fails to finalize on riscv64 build
Date: Sat, 16 Apr 2022 00:33:06 +0000
Message-ID: <168829.c1100484339@nixpkgs.nixlore.dev>
In-Reply-To: <168829@nixpkgs.nixlore.dev>
References: <168829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168829#issuecomment-1100484339
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
/build/.attr-0: line 14: /nix/store/76ry6fv0c7n31ah9jg0jm3mqci2n5knb-coreutils-riscv64-unknown-linux-gnu-9.0/bin/id: cannot execute binary file: Exec format error
builder for '/nix/store/n3nq3d79cvsf98b5pw1z88jn74xp43fv-logrotate.conf.drv' failed with exit code 126
```
Yeah, I think this is a cross-compilation issue.
Of course an x86 host can't execute a riscv64 program.
Now then... How to fix this... hmm...
