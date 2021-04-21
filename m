From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: prefer self over super and, add dependencies for completion-*, gitsigns-nvim, and telescope-* plugins
Date: Wed, 21 Apr 2021 03:24:24 +0000
Message-ID: <119977.c823749427@nixpkgs.nixlore.dev>
In-Reply-To: <119977@nixpkgs.nixlore.dev>
References: <119977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119977#issuecomment-823749427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you ever happen to get a chance to read my comment here?: [#119356 (comment)](https://github.com/NixOS/nixpkgs/pull/119356#issuecomment-819019006)

I think I have read it and forgot about it again. I just looked at the file and since most are using super I thought that is the correct way. I think you should update all super to self to prevent that in the future.

> I suspect I'm just missing something, but if I'm not, wouldn't it be better policy to default to using self when specifying these dependencies rather than super?

Yeah, it would.
