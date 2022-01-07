From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: explicitly opt-out GPL-licensed libraries/plugins
Date: Fri, 07 Jan 2022 11:12:38 +0000
Message-ID: <153787.c1007327230@nixpkgs.nixlore.dev>
In-Reply-To: <153787@nixpkgs.nixlore.dev>
References: <153787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153787#issuecomment-1007327230
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the GSL, it seems like it's needed for MathMore, is that correct?

It turns out that MathMore is enabled (by default) once GSL is included, which is contrary to my previous understanding. Maybe I should leave it as is, sorry for the trouble.

https://root.cern/doc/master/group__MathMore.html

Should I open anothe PR to add OpenBLAS and LAPACK, or simply change the title and PR message and do it here?
