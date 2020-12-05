From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: small formatting improvements
Date: Sat, 05 Dec 2020 12:49:44 +0000
Message-ID: <105969.c739246824@nixpkgs.nixlore.dev>
In-Reply-To: <105969@nixpkgs.nixlore.dev>
References: <105969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105969#issuecomment-739246824
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
nixpkgs on  patch-7 [!]
❯ nix-build nixos/release.nix -A manual.x86_64-linux                                                                                                                                                                                       <<<
these derivations will be built:
  /nix/store/xqmq3ajrdqycsnp8p5fzk39aw4lkwmjv-generated-docbook.drv
  /nix/store/sjy1kb3lhfhij4hnyc6n24r5apdjlssz-nixos-manual-combined.drv
  /nix/store/595ynw127rfaz4fvvijqh7rzlh10g43i-manual-olinkdb.drv
  /nix/store/6r64y841xj1wgy0hpp29vf1hls96dg4r-nixos-manual-html.drv
building '/nix/store/xqmq3ajrdqycsnp8p5fzk39aw4lkwmjv-generated-docbook.drv'...
building '/nix/store/sjy1kb3lhfhij4hnyc6n24r5apdjlssz-nixos-manual-combined.drv'...

manual-combined.xml validates

man-pages-combined.xml validates
building '/nix/store/595ynw127rfaz4fvvijqh7rzlh10g43i-manual-olinkdb.drv'...
Writing /nix/store/l49yx34lzqxvjw6fd69vrbsi880zg056-manual-olinkdb/manual.db for book(book-nixos-manual)
building '/nix/store/6r64y841xj1wgy0hpp29vf1hls96dg4r-nixos-manual-html.drv'...
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
/nix/store/vil7fsfxizmfnkmbn9ximi7svk18zr9j-nixos-manual-html

nixpkgs on  patch-7 took 36s
❯
```
