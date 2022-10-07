From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonup-ng: init at 0.2.1
Date: Fri, 07 Oct 2022 09:02:53 +0000
Message-ID: <193062.c1271321096@nixpkgs.nixlore.dev>
In-Reply-To: <193062@nixpkgs.nixlore.dev>
References: <193062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193062#issuecomment-1271321096
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, welcome to the wonderful world of nix. I was just about to do this funny enough.
Please read [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), specifically [#submitting-changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes).
5a2e9b28f239d1defe0cc2034ec4f20863214827 is considered bloat, please remove it. You can [rebase](https://git-scm.com/docs/git-rebase) instead if you need to avoid conflicts.
b1455145045c3375bcb27298acaf8daf4f539b62 is considered bloat, please edit the [original commit](https://github.com/NixOS/nixpkgs/commit/49f41174336db77b0d898c97c70e0efbc27b1ec1) where you add the package with the fix.
49f41174336db77b0d898c97c70e0efbc27b1ec1 should be: "python3Packages.protonup-ng: init at 0.2.1"
6dfead8258c4b9d088f506bb8a51278e5a064ba4 should be: "maintainers: add icedborn"
