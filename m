From: "tarik02" <tarik02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Sat, 22 May 2021 14:54:43 +0000
Message-ID: <122420.c846419420@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-846419420
X-GitHub-Login: tarik02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @AkihiroSuda you should try to replace `v9fs_co_telldir(pdu, fidp)` calls to `telldir(fidp->fs.dir.stream)`. One match in `9p.c` and one in `codir.c`.
> 
> 
> 
> @Tarik02 Is that change needed universally? I thought it’s for Apple Silicon?

Universally.
