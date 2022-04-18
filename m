From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlibWithCuda` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 16:47:15 +0000
Message-ID: <169148.c1101557640@nixpkgs.nixlore.dev>
In-Reply-To: <169148@nixpkgs.nixlore.dev>
References: <169148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169148#issuecomment-1101557640
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bisected a similar bug (dm-tree failure) to
```
52f8cf58a4504e5e219faebffa51033e400e3aec is the first bad commit
commit 52f8cf58a4504e5e219faebffa51033e400e3aec
Author: Fabián Heredia Montiel <fabianhjr@protonmail.com>
Date:   Thu Mar 24 11:28:35 2022 -0600

    linux.stdenv: gcc_10 → gcc_11

 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)
```
