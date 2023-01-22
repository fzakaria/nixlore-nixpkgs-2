From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 03:01:27 +0000
Message-ID: <212032.c1399391889@nixpkgs.nixlore.dev>
In-Reply-To: <212032@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#issuecomment-1399391889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 ➜ ldd ./result/bin/.fwupdtool-wrapped
        linux-vdso.so.1 (0x00007ffd94ffa000)
        libfwupdengine.so => not found
        libfwupdutil.so => not found
        libfwupd.so.2 => /nix/store/kynnzqab1d12frjpjvzh1qirrmvn95p3-fwupd-1.8.9-lib/lib/libfwupd.so.2 (0x00007f05a032d000)
        libfwupdplugin.so => not found
```

some meson variable is still wrong.

Using patchelf is probably not the right choice here.

Edit: got it working 🎉
