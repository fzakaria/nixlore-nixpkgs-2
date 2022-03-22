From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Tue, 22 Mar 2022 17:18:53 +0000
Message-ID: <163924.c1075413355@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#issuecomment-1075413355
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping to keep the changes small to get them into staging-next before the merge, but I suppose we can aim abit bigger now that that's over.

@symphorien We can do that, I guess there usually isn't much use to trying to patch ELF files for a Darwin target. For consistency's sake I'll do the same to `fixDarwinDylibNames` as well then.
