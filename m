From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 18:00:40 +0000
Message-ID: <138519.r758167633@nixpkgs.nixlore.dev>
In-Reply-To: <138519@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#pullrequestreview-758167633
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat!

I'm running a build now, but it's kinda slow because the parallelism seems limited. It's only running 4 `./interp` calls at a time even though my NIX_BUILD_CORES is 32, do you know why that might be?
