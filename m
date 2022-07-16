From: "DimStar77" <DimStar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix hardcoded version
Date: Sat, 16 Jul 2022 10:19:12 +0000
Message-ID: <181708.c1186143817@nixpkgs.nixlore.dev>
In-Reply-To: <181708@nixpkgs.nixlore.dev>
References: <181708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181708#issuecomment-1186143817
X-GitHub-Login: DimStar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh really :-)
> 
> ```
> Retrieving: bzip2-1.0.8-4.5.x86_64.rpm
> # ls /usr/lib64/libbz2.so.1.0.*
> /usr/lib64/libbz2.so.1.0.6
> ```
> 
> EDIT: I tried notifying them about this nit in tumbleweed's bzip2.

Imho, the error is assuming that library versioning is coupled in any way to package versions.

As long as the abi stays the same (no changes/additions/removals) there is no reason to change the library versioning
