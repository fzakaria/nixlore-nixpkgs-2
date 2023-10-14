From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nfs4.{simple,kerberos}: use a nonzero fsid
Date: Sat, 14 Oct 2023 22:35:25 +0000
Message-ID: <257663.c1763198606@nixpkgs.nixlore.dev>
In-Reply-To: <257663@nixpkgs.nixlore.dev>
References: <257663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257663#issuecomment-1763198606
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://linux.die.net/man/5/exports

> For NFSv4, there is a distinguished filesystem which is the root of all exported filesystem. This is specified with fsid=root or fsid=0 both of which mean exactly the same thing. 

Some discussion here too https://wiki.archlinux.org/title/Talk:NFS/Troubleshooting
