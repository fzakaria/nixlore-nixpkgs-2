From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use lib.boolToCMakeString where possible
Date: Sun, 21 Aug 2022 00:35:27 +0000
Message-ID: <187347.c1221437301@nixpkgs.nixlore.dev>
In-Reply-To: <187347@nixpkgs.nixlore.dev>
References: <187347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187347#issuecomment-1221437301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, we would use the full [`-D${flagName}:BOOL=ON` form](https://cmake.org/cmake/help/latest/manual/cmake.1.html#options)

then we would need to change all the cmakeFlags or add it in the hook that parses cmakeFlags. I am not familiar enough with cmake to know the implications of that but if it is only for the GUI I would think we can safely ignore that.

> Though this being CMake, I would not be surprised if some people used string comparison on option values.

I don't really want to cause a massive rebuild to find that out 😅
