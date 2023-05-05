From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Fri, 05 May 2023 10:20:05 +0000
Message-ID: <229867.r1414527957@nixpkgs.nixlore.dev>
In-Reply-To: <229867@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#pullrequestreview-1414527957
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Please create another commit that creates you as a maintainer in `maintainers/maintainer-list.nix`
2. Make that commit happen before your current one with message `maintainers: add flemzord`
3. Add the package to `pkgs/top-level/all-packages.nix`
4. This adding should happen in the same commit as creating the package expression
5. The commit message should say `moon: init at v1.4.0`

So there should be 2 commits touching 3 files.
