From: "dxu-anduril" <dxu-anduril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Sun, 09 May 2021 19:53:58 +0000
Message-ID: <91748.c835874385@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-835874385
X-GitHub-Login: dxu-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I tried starting it like that and still received the same error:
```nix-shell --pure -p stdenv

[nix-shell:~]$ clang test.c
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```

For context, this is on the latest Big Sur.
