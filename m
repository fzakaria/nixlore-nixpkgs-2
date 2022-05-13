From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix i686 build
Date: Fri, 13 May 2022 14:38:39 +0000
Message-ID: <172866.c1126130995@nixpkgs.nixlore.dev>
In-Reply-To: <172866@nixpkgs.nixlore.dev>
References: <172866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172866#issuecomment-1126130995
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but this means that the patch will rot over time because i686/aarch32 is usually not tested when updating packages.

It's worth noting that in this case I updated the package because https://zh.fail/ listed it as having 28 dependents. Also, I doubt that this patch would break with later updates of `http-parser` package because it's officially deprecated and unlikely to have updates (https://github.com/nodejs/http-parser/issues/522).

@ofborg build pkgsi686Linux.http-parser
