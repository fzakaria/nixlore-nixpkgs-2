From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell gio system dependency escalation
Date: Tue, 18 Jul 2023 23:28:24 +0000
Message-ID: <243553.c1641121944@nixpkgs.nixlore.dev>
In-Reply-To: <243553@nixpkgs.nixlore.dev>
References: <243553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243553#issuecomment-1641121944
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is the `meta.pkgConfigModules` package attribute which would make `__CabalEagerPkgConfigWorkaround` slightly less awful, but this meta information is still missing from many library packages.
