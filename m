From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.11 GUI install on Pinebook Pro fails due to read-only efivarfs / bootctl SIGSEGV
Date: Fri, 03 Mar 2023 12:01:03 +0000
Message-ID: <219330.c1453428581@nixpkgs.nixlore.dev>
In-Reply-To: <219330@nixpkgs.nixlore.dev>
References: <219330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219330#issuecomment-1453428581
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reinstalling with the latest 23.05 unstable KDE GUI installer as of today looks like it worked, i.e. no error, ticking 'Restart Now' and clicking 'Done'...

but it is stuck in a boot loop:
```
    EFI Default Loader
[long line of garbled, repeating glyphs]
        Boot in 10 s.
```
is all I see.  It counts down, briefly blanks (might be a boot attempt?) and reenters the same screen. Forever.
