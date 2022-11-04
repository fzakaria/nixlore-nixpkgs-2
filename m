From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] updateGolangSysHook: init
Date: Fri, 04 Nov 2022 16:12:06 +0000
Message-ID: <199243.c1303820482@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243#issuecomment-1303820482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cobsidering that the fix is relatively easynfor individual packages AFAIU: how about filing upstream patches and if people actually need the fixes, we can pull in the patches here?

I did this already for a handful of packages. Half of those did upstream submitted patch did not apply to the release version and I needed to redo the patch. gomod is not helping in this either and is more an annoyance with its strictness.

Some packages I just upgraded to an unstable version because the vendoring was so broken and I couldn't fix it.
