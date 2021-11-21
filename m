From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 21 Nov 2021 18:30:43 +0000
Message-ID: <146765.c974869521@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-974869521
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding an argument to the derivation for building the C extension? It should default to off, but a user could easily enable it at their own risk for the time being (at least until we figure out the underlying issue).
