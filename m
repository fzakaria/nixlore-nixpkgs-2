From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] gitlab: 16.3.4 -> 16.4.1
Date: Sat, 30 Sep 2023 06:36:32 +0000
Message-ID: <258148.c1741695083@nixpkgs.nixlore.dev>
In-Reply-To: <258148@nixpkgs.nixlore.dev>
References: <258148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258148#issuecomment-1741695083
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, I was just running into `error: all build users are currently in use; consider creating additional users and adding them to the ‘nixbld’ group` :laughing:

Result of `nixpkgs-review pr 258148` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- rubyPackages_2_7.re2

  11 packages built:

- gitaly
- gitlab
- gitlab-container-registry
- gitlab-ee
- gitlab-elasticsearch-indexer
- gitlab-pages
- gitlab-shell
- gitlab-workhorse
- rubyPackages.re2 (rubyPackages_3_1.re2)
- rubyPackages_3_0.re2
- rubyPackages_3_2.re2
