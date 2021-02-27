From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Sat, 27 Feb 2021 17:15:17 +0000
Message-ID: <114411.c787104630@nixpkgs.nixlore.dev>
In-Reply-To: <114411@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#issuecomment-787104630
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supporting build with external `boost-build` may put extra burden on maintainers, so I, personally, would not call for that. I think it would only be viable if we extracted the exact `boost-build` version that corresponds to each given `boost` version (e.g. by looking at the submodule versions at https://github.com/boostorg/boost/tree/master/tools). That should prevent possible incompatibilities.
