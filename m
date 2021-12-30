From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildDotnetModule: add passthru.fetch-deps"
Date: Thu, 30 Dec 2021 00:19:07 +0000
Message-ID: <152617.c1002822386@nixpkgs.nixlore.dev>
In-Reply-To: <152617@nixpkgs.nixlore.dev>
References: <152617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152617#issuecomment-1002822386
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, I talked with Ivar, and they said that they would try to find a fix in the next few days. Until then they agreed that it would be best to revert it. 

If I knew why this would be happening I would have submitted a patch for that, but this code is definitely at fault. When I uncommented it, then my own passthru attribute worked as expected
