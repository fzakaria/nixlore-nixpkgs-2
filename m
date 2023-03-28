From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Tue, 28 Mar 2023 13:11:54 +0000
Message-ID: <223518.c1486863471@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1486863471
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the part about libcrypt:

```
     57897:	find library=libcrypt.so.2 [0]; searching
     57897:	 search path=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/glibc-hwcaps/x86-64-v2:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls/x86_64/x86_64:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls/x86_64:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls/x86_64:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/x86_64/x86_64:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/x86_64:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/x86_64:/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib		(RUNPATH from file /nix/store/vsg6xk4i3ggl4873i1dsic7whapqvm2y-pleroma-2.5.1/lib/crypt-1.0.1/priv/crypt.so)
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/glibc-hwcaps/x86-64-v2/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls/x86_64/x86_64/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls/x86_64/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls/x86_64/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/tls/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/x86_64/x86_64/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/x86_64/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/x86_64/libcrypt.so.2
     57897:	  trying file=/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/libcrypt.so.2
     57897:
     57897:
     57897:	calling init: /nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/libcrypt.so.2
     57897:
     57897:
     57897:	calling init: /nix/store/vsg6xk4i3ggl4873i1dsic7whapqvm2y-pleroma-2.5.1/lib/crypt-1.0.1/priv/crypt.so
     57897:
     57897:
     57897:	calling fini: /nix/store/vsg6xk4i3ggl4873i1dsic7whapqvm2y-pleroma-2.5.1/lib/crypt-1.0.1/priv/crypt.so [0]
     57897:
     57897:
     57897:	calling fini: /nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33/lib/libcrypt.so.2 [0]
```
