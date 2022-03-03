From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 3.3.1 -> 3.4.0
Date: Thu, 03 Mar 2022 17:44:00 +0000
Message-ID: <161292.c1058314085@nixpkgs.nixlore.dev>
In-Reply-To: <161292@nixpkgs.nixlore.dev>
References: <161292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161292#issuecomment-1058314085
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that it is a problem with how dependencies are installed with nixpkgs-review. I have no problem when installing pgcli with python3.10, so it's not a python version error. Also have no problem when doing `nix build .#pgcli` to build it.
And when you look at similar issues in psycopg2's repo, the author always points to an installation issue (e.g. https://github.com/psycopg/psycopg2/issues/1338).
