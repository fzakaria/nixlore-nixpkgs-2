From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Sun, 09 Aug 2020 15:09:04 +0000
Message-ID: <94983.c671063434@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-671063434
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some `enable*` options are better with a `true` default, but there is only a `mkEnableOption` in the lib.
> Eg. `openFirewall` in #94917

`openFirewall` should really be `false` by default, because we want the user to know that they potentially open themselves to the network.
