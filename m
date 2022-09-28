From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Wed, 28 Sep 2022 22:08:44 +0000
Message-ID: <186697.c1261513776@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1261513776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not skilled in Nix yet but maybe changing `${python3`... with `${pkgs.python3`... (and the same for R) should print the path without ensuring the dependency to be installed. Then maybe some overidable options can be added to install engines (which can be defaulted to true in order to not making a breaking change).

That change wouldn't work. Also making options for everything increases the package complexity and all combinations are never tested. The best option would be if quarto would just pickup the packages from PATH and they are not set in the wrapper.
