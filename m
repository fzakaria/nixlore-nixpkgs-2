From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Fri, 06 Oct 2023 10:56:26 +0000
Message-ID: <258968.c1750407785@nixpkgs.nixlore.dev>
In-Reply-To: <258968@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#issuecomment-1750407785
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so now I observe compilation errors in ofborg due to dpdk support enabled. It might be possible to fix it via an update, but let's not deal with that here, and add a comment near `enableDpdk ? false` stating that there are compilation errors when this feature is enabled.
