From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable native-comp
Date: Wed, 17 Aug 2022 13:15:26 +0000
Message-ID: <176780.c1217996210@nixpkgs.nixlore.dev>
In-Reply-To: <176780@nixpkgs.nixlore.dev>
References: <176780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176780#issuecomment-1217996210
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I've had problems building emacs packages on aarch64 in the past, package builds would crash. Let's run a couple packages through ofborg to make sure this is fixed, and if not only enable it on x86 by default.

@ofborg build emacsPackagesNg.magit emacsPackagesNg.counsel emacsPackagesNg.vterm
