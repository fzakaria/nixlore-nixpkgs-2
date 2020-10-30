From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] zfs-replicate: 1.1.14 -> 1.2.3
Date: Fri, 30 Oct 2020 16:31:33 +0000
Message-ID: <101970.c719657611@nixpkgs.nixlore.dev>
In-Reply-To: <101970@nixpkgs.nixlore.dev>
References: <101970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101970#issuecomment-719657611
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encourage everyone to do a dry run against 20.09 to make sure their workflows aren't broken. I think next ZHF I'll include some documentation around verify your workflow isn't broken.

```
sudo nixos-rebuild -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/release-20.09.tar.gz dry-run
```

this might be difficult if module options changed though.
