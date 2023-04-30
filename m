From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Sun, 30 Apr 2023 04:09:20 +0000
Message-ID: <227947.c1528934324@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1528934324
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some minor changes are needed to support boards that now use binman. binman depends on `pyelftools`, and boards that use binman no longer have a `u-boot.itb` target (it is still built, but is not a separate target). This effects at least all the Rockchip boards, and maybe others.
