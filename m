From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kneed: init at 0.8.3
Date: Tue, 16 May 2023 08:56:49 +0000
Message-ID: <232086.c1549267482@nixpkgs.nixlore.dev>
In-Reply-To: <232086@nixpkgs.nixlore.dev>
References: <232086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232086#issuecomment-1549267482
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it on python3.10, works fine with python3.11.

When I start python3.10 it uses packages compiled for python3.11 (as seen in the log). Not sure if that is nix-review issue or an actual issue.
