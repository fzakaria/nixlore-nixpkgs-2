From: "nixdrin" <nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Fri, 26 Jan 2024 19:31:16 +0000
Message-ID: <259395.c1912583837@nixpkgs.nixlore.dev>
In-Reply-To: <259395@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#issuecomment-1912583837
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed another trivial conflict in `pkgs/top-level/python-packages.nix`. The "pkgs/by-name" GitHub check then started failing for some reason beyond my understanding. I managed to make it happy by moving gtimelog to `pkgs/by-name`. No other changes, still works exactly the same as before.
