From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: generalise showPlatforms
Date: Fri, 24 Mar 2023 10:14:04 +0000
Message-ID: <222792.c1482560704@nixpkgs.nixlore.dev>
In-Reply-To: <222792@nixpkgs.nixlore.dev>
References: <222792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222792#issuecomment-1482560704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs Maybe you'll want to fix this for static and cross builds, but if not, I'd suggest completely revert the commits beginning from @SuperSandro2000's.

I tested this with the gcc arches added to a machine when gcc.arch/march are set and there it yielded useful results. 😅
