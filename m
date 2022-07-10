From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86videointel: Use the `crocus` and `iris` DRI drivers
Date: Sun, 10 Jul 2022 20:20:56 +0000
Message-ID: <180523.c1179792567@nixpkgs.nixlore.dev>
In-Reply-To: <180523@nixpkgs.nixlore.dev>
References: <180523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180523#issuecomment-1179792567
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using modesetting a while back, but at that time it provided much worse performance than the intel ddx, especially for older hardware. If this has changed recently and the intel ddx won't be supported going forward, maybe we should drop it instead? I think not providing a driver is better than providing a broken one..
