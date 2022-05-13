From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: make static binaries not depend on Nix store paths
Date: Fri, 13 May 2022 20:19:44 +0000
Message-ID: <172892.r972770409@nixpkgs.nixlore.dev>
In-Reply-To: <172892@nixpkgs.nixlore.dev>
References: <172892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172892#pullrequestreview-972770409
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran into this literally yesterday. Thanks for fixing it. Works fine on CentOS 7.4, which has an empty `/etc/terminfo` and a real database in `/usr/share/terminfo`.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
