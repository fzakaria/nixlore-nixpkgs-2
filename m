From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310 is broken on x86_64-darwin
Date: Wed, 12 Jan 2022 21:01:50 +0000
Message-ID: <154120.c1011448062@nixpkgs.nixlore.dev>
In-Reply-To: <154120@nixpkgs.nixlore.dev>
References: <154120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154120#issuecomment-1011448062
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably by sheer luck today's 12.2 beta added a better log message here:

```
python3> dyld[20140]: dyld cache '/System/Library/dyld/dyld_shared_cache_x86_64h' not loaded: syscall to map cache into shared region failed
python3> dyld[20140]: Library not loaded: /usr/lib/libSystem.B.dylib
python3>   Referenced from: /private/tmp/nix-build-python3-3.10.1.drv-0/Python-3.10.1/python.exe
python3>   Reason: tried: '/private/tmp/nix-build-python3-3.10.1.drv-0/Python-3.10.1/libSystem.B.dylib' (no such file), '/usr/lib/libSystem.B.dylib' (no such file), '/usr/local/lib/libSystem.B.dylib' (no such file)
```
