From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: 1.4.00.26453 -> 1.5.00.10453
Date: Tue, 10 May 2022 10:33:47 +0000
Message-ID: <170863.c1122214795@nixpkgs.nixlore.dev>
In-Reply-To: <170863@nixpkgs.nixlore.dev>
References: <170863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170863#issuecomment-1122214795
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/039f1fe1f0ec4ce12a82ed88fc251f2d2fd32849/pkgs/applications/networking/instant-messengers/teams/default.nix#L123-L126

This relies on the wrapper being a shell script, which was changed by https://github.com/NixOS/nixpkgs/pull/164163.
