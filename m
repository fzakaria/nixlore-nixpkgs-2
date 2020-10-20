From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use the new zstd compression of kernel 5.9
Date: Tue, 20 Oct 2020 05:17:14 +0000
Message-ID: <101108.c712595539@nixpkgs.nixlore.dev>
In-Reply-To: <101108@nixpkgs.nixlore.dev>
References: <101108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101108#issuecomment-712595539
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've [probably] been using it through a xanmod patch, not recently since the 5.9 release though. What I have in my files are

```
        # Kernel compression algorithm
        KERNEL_XZ = mkForce no;
        KERNEL_LZ4 = mkForce no;
        KERNEL_ZSTD = mkForce yes;
```

and adding `zstd` to `nativeBuildInputs` of the kernel derivation
