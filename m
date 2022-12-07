From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk*: disable openjfx by default; openjfx*: add with{Media,Webkit} options
Date: Wed, 07 Dec 2022 23:24:55 +0000
Message-ID: <205059.c1341734131@nixpkgs.nixlore.dev>
In-Reply-To: <205059@nixpkgs.nixlore.dev>
References: <205059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205059#issuecomment-1341734131
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other advantages of the way this PR is:
- This will make everything more consistent with out Darwin packages (that disable `openjfx` by default in all versions)
- Should reduce the closure size in many cases (since many folks will not need to download `openjfx` anymore)
