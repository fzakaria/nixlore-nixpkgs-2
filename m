From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport release-23.05] Add packages
Date: Sat, 03 Jun 2023 00:16:02 +0000
Message-ID: <235645.c1574475306@nixpkgs.nixlore.dev>
In-Reply-To: <235645@nixpkgs.nixlore.dev>
References: <235645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235645#issuecomment-1574475306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something weird is still going on:
- You are adding more packages and maintainers.
- The maintainer commit should come first otherwise the commits adding packages will not be able to find it.
- There are multiple init commits, even though only the first two introduce new package.
- There should not be any merge requests in the PR.
