From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs / steam / steam-run can't run 32-bit game
Date: Fri, 18 Feb 2022 13:46:18 +0000
Message-ID: <160619.c1044549957@nixpkgs.nixlore.dev>
In-Reply-To: <160619@nixpkgs.nixlore.dev>
References: <160619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160619#issuecomment-1044549957
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should install steam by adding [`programs.steam.enable=true;`](https://search.nixos.org/options?channel=unstable&show=programs.steam.enable&from=0&size=50&sort=relevance&type=packages&query=programs.steam.enable) as that option enable also 32-bits OpenGL libraries
