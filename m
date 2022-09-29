From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsv: 0.9-1 -> 3.0
Date: Thu, 29 Sep 2022 11:01:24 +0000
Message-ID: <193491.c1262118324@nixpkgs.nixlore.dev>
In-Reply-To: <193491@nixpkgs.nixlore.dev>
References: <193491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193491#issuecomment-1262118324
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, indeed I can reproduce the tree view crash...

```
fsv:ERROR:../src/geometry.c:1415:geometry_treev_platform_theta: assertion failed: (!geometry_treev_is_leaf( dnode ) || NODE_IS_METANODE(dnode))
Bail out! fsv:ERROR:../src/geometry.c:1415:geometry_treev_platform_theta: assertion failed: (!geometry_treev_is_leaf( dnode ) || NODE_IS_METANODE(dnode))
```

I'm not sure what you mean by the context menus in the sidebar though; the side bars are populated for me and I can click on items to have the main view move to them, but what are the context menus supposed to be/do?

The existing 0.9 version also didn't work well for me (but I didn't spend a lot of time with it), so I tried to do this upgrade. But if you think the new fork is not good enough (yet), feel free to close this PR.
