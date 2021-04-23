From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Fri, 23 Apr 2021 03:57:56 +0000
Message-ID: <92708.c825368270@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-825368270
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big sur issues are because I'm building on big sur, and the range of commits that had that issue but not others were all based on master before the fix for it was merged: https://github.com/NixOS/nixpkgs/pull/107013.

So it's possible one of those was working on darwin if you tested them on catalina.
