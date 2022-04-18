From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unscd: init at 0.53"
Date: Mon, 18 Apr 2022 11:44:49 +0000
Message-ID: <169190.c1101337706@nixpkgs.nixlore.dev>
In-Reply-To: <169190@nixpkgs.nixlore.dev>
References: <169190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169190#issuecomment-1101337706
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think defaultText is a required field for an option, but I may be wrong here.
> 
> it is if the `default` references `pkgs` or `config` in some way, which is what happened here

I am pretty sure that I saw in the past fields with `default = pkgs.something` (was very common for `package` option in modules) without `defaultText` and not having any issues. But this was way before (NixOS 19.09 or 21.05), maybe something changed.
