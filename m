From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 05:10:03 +0000
Message-ID: <201859.c1328552324@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328552324
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into those other options to reduce pain-points @abathur.

It looks like `resholve` uses `python27Packages` as an arg instead of `python27` directly so probably related to why the override you are attempting isn't having an effect. ( `rg python pkgs/development/misc/resholve/`)
