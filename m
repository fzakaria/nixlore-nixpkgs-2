From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thinkfan: rewrite for 1.2 update
Date: Sun, 07 Feb 2021 13:38:19 +0000
Message-ID: <111624.c774675896@nixpkgs.nixlore.dev>
In-Reply-To: <111624@nixpkgs.nixlore.dev>
References: <111624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111624#issuecomment-774675896
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an `extraArgs` option because there is no way pass an option without also loosing the `-c thinkfan.conf`. I needed this to change the bias, which can't be done from the configuration.
