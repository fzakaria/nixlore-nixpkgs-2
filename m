From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: add missing dependencies when on darwin
Date: Wed, 12 May 2021 01:37:15 +0000
Message-ID: <122508.c839367165@nixpkgs.nixlore.dev>
In-Reply-To: <122508@nixpkgs.nixlore.dev>
References: <122508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122508#issuecomment-839367165
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the logs
```
error: linking with `/nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc` failed: exit
  |
  = note: "/nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc" "-m64" "-arch" "x86_64"
  = note: ld: framework not found DiskArbitration
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)


error: aborting due to previous error

error: could not compile `sysinfo`
```
Feel free to add the missing `DiskArbitration` and ping me, I can test again
