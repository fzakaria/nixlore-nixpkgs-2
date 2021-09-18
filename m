From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 18 Sep 2021 18:43:03 +0000
Message-ID: <133984.c922354279@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-922354279
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Update to latest `sourcehut` releases, removing a merged patch and wrong `cp` in `buildsrht`.
- [X] Remove `buildsrht` from `scmsrht`'s `propagatedBuildInputs`. I guess others like `redis` should be removed too.
