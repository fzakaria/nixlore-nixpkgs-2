From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchman: 2023.01.30.00 -> 2023.08.14.00
Date: Sun, 13 Aug 2023 16:02:42 +0000
Message-ID: <248628.c1676400051@nixpkgs.nixlore.dev>
In-Reply-To: <248628@nixpkgs.nixlore.dev>
References: <248628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248628#issuecomment-1676400051
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gcc` is for building watchman. If you install `watchman` from binary cache, `gcc` is not needed.

I thought so but no, gcc still ends up in the _output_ closure. I did install the package from binary cache. It seems to have come from the python bindings. I've added more details to the issue #248660.

That said, now I feel that this is beyond the scope of this PR. Maybe we should first get this update merged, and we can address #248660 in the future!
