From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: 3.1.12 -> 4.1.3
Date: Wed, 23 Aug 2023 20:47:33 +0000
Message-ID: <250969.c1690616250@nixpkgs.nixlore.dev>
In-Reply-To: <250969@nixpkgs.nixlore.dev>
References: <250969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250969#issuecomment-1690616250
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build. With this release a lot of components (e.g. the binaries) have been moved to other external locations, see https://github.com/projectM-visualizer/projectm/commit/9e9f4ca1b2b767e7e35db60907b2868b096973b6 for more information.

As is, this now only includes the binaries and the binaries and frontends would have to be separate packages in nixpkgs I think. 
Let me know what you think or how to proceed.
