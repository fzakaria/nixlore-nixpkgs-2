From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Fri, 06 Oct 2023 16:18:36 +0000
Message-ID: <258968.c1751036448@nixpkgs.nixlore.dev>
In-Reply-To: <258968@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#issuecomment-1751036448
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK so now I observe compilation errors in ofborg due to dpdk support enabled.

Interesting.  Where do you see the status of ofborg builds? I can't seem to see anything in the `Checks` section.

> It might be possible to fix it via an update, but let's not deal with that here, and add a comment near `enableDpdk ? false` stating that there are compilation errors when this feature is enabled.

Agreed.  I've now pushed changes that disabled the Dpdk feature for now.
