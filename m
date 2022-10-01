From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Sat, 01 Oct 2022 22:30:27 +0000
Message-ID: <187960.c1264497140@nixpkgs.nixlore.dev>
In-Reply-To: <187960@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#issuecomment-1264497140
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gogdl` now fails to build for me on the latest nixos-unstable with `ModuleNotFoundError: No module named 'setuptools'`. Not sure which module in the dependency chain removed `setuptools`, but adding it into `propagatedBuildInputs` seems to work.
