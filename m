From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: init at 3.10a1
Date: Thu, 12 Nov 2020 23:52:23 +0000
Message-ID: <100384.c726413679@nixpkgs.nixlore.dev>
In-Reply-To: <100384@nixpkgs.nixlore.dev>
References: <100384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100384#issuecomment-726413679
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3 should still point to python38 .... https://github.com/NixOS/nixpkgs/blob/2deeb58f49480f468adca6b08291322de4dbce6b/pkgs/top-level/all-packages.nix#L10402

unless you have an overlay. But that's not nixpkgs, that's your local machine at that point.
