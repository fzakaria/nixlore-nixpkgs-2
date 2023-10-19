From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scalingo: init at 1.29.1
Date: Thu, 19 Oct 2023 07:31:37 +0000
Message-ID: <224858.r1686896723@nixpkgs.nixlore.dev>
In-Reply-To: <224858@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858#pullrequestreview-1686896723
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you remove the `/bin/dists` file (don't know what it is) in a `postInstall` phase?

Also, this package should follow the new packge location convention. Could you move this package to `pkgs/by-name/sc/scalingo/` as described in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
