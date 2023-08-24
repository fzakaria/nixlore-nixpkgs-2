From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxxabi on Darwin
Date: Thu, 24 Aug 2023 09:45:18 +0000
Message-ID: <251091.c1691361844@nixpkgs.nixlore.dev>
In-Reply-To: <251091@nixpkgs.nixlore.dev>
References: <251091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251091#issuecomment-1691361844
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remove those two lines, I get this:
```
$ nix-build -A llvmPackages_15.libcxxabi
this path will be fetched (0.10 MiB download, 0.70 MiB unpacked):
  /nix/store/zr2nd4absbflmdhgh0l2w5n26l9m5alx-libcxxabi-15.0.7
copying path '/nix/store/zr2nd4absbflmdhgh0l2w5n26l9m5alx-libcxxabi-15.0.7' from 'https://cache.nixos.org'...
/nix/store/zr2nd4absbflmdhgh0l2w5n26l9m5alx-libcxxabi-15.0.7
```
I can try again with `substitute = false` if it helps, but I'm not sure how long it'll take.
