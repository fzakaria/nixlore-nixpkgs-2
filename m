From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Tue, 12 Apr 2022 08:19:17 +0000
Message-ID: <168071.c1096334980@nixpkgs.nixlore.dev>
In-Reply-To: <168071@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#issuecomment-1096334980
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems, apsw calls `setup()` when running through `setup.py` and there, some tests get removed. 
(see https://github.com/rogerbinns/apsw/issues/335#issuecomment-1096308528)
