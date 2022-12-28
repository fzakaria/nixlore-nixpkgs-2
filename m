From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizip2 -> minizip-ng: 2.10.6 -> 3.0.7
Date: Wed, 28 Dec 2022 23:02:19 +0000
Message-ID: <205689.r1232064284@nixpkgs.nixlore.dev>
In-Reply-To: <205689@nixpkgs.nixlore.dev>
References: <205689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205689#pullrequestreview-1232064284
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome, `pkgsStatic` & `pkgsCross` WFM now.

Maybe worth adding a clause to the `postInstall` to similarly symlink the `.a` file if it exists.

Reviewed-by: risicle <risicle@users.noreply.github.com>
