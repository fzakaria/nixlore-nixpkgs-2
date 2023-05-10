From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot` not working in an `lxd` container
Date: Wed, 10 May 2023 15:24:23 +0000
Message-ID: <228764.c1542403780@nixpkgs.nixlore.dev>
In-Reply-To: <228764@nixpkgs.nixlore.dev>
References: <228764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228764#issuecomment-1542403780
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think `nixos-rebuild boot` will execute any code from the module system directly (ie. activation scripts). So how do we teach `nixos-rebuild boot` to run `ln -fs $systemConfig/init /sbin/init`?

I found some time to dig into the depths of how NixOS builds systems and now have the understanding I was missing to solve this problem.
