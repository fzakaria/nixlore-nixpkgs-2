From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Mon, 26 Dec 2022 13:28:02 +0000
Message-ID: <192285.c1365177366@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1365177366
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The static directory is now built by symlinking all the configured frontends etc.

With confinement enabled, all store paths in the closure are bind‐mounted to make them accessible. I used `pkgs.closureInfo` to collect the list of paths, but I am not sure if that is the best way to do it.
