From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metabase: 0.38.0 -> 0.41.4
Date: Sat, 11 Dec 2021 21:39:02 +0000
Message-ID: <150151.c991791706@nixpkgs.nixlore.dev>
In-Reply-To: <150151@nixpkgs.nixlore.dev>
References: <150151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150151#issuecomment-991791706
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Releases don't explode once upstream deems them "unsupported", it simply means that upstream won't make backport releases for vulnerabilities found during the unsupported period. In that sense, the majority of software in nixpkgs has zero "supported" period as they don't do **any** stable releases. If a vulnerability _were_ found during the unsupported period and we were unable to patch it ourselves, then we could consider bumping. As it is, in all likelihood it will be fine and we can leave users to have their stable software.

On top of this, I'd _really_ hate for what the gitlab maintainers do (at the protestations of others) to become a template for other packages.
