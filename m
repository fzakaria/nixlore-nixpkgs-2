From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python310Packages.cleo: 1.0.0a5 -> 2.0.1
Date: Fri, 02 Dec 2022 00:25:53 +0000
Message-ID: <203396.c1334613830@nixpkgs.nixlore.dev>
In-Reply-To: <203396@nixpkgs.nixlore.dev>
References: <203396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203396#issuecomment-1334613830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Instead of python310Packages.poetry people should really be using python310Packages.poetry-core so it's fine if that breaks.
> 
> They're not quite the same thing though. One is a CLI interface, the other is a build library.

True, but `poetry` is also the CLI and isn't broken (yet).
