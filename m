From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fixup build with other than gcc11
Date: Mon, 25 Apr 2022 06:51:30 +0000
Message-ID: <170201.c1108141768@nixpkgs.nixlore.dev>
In-Reply-To: <170201@nixpkgs.nixlore.dev>
References: <170201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170201#issuecomment-1108141768
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this also fixes cross-compilation to linux-aarch64.

Note that I applied this on top of staging-next (to test the build), since there's a fix for man-db cross-compilation still pending in staging-next.
