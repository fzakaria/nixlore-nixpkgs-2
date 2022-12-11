From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Sun, 11 Dec 2022 23:24:53 +0000
Message-ID: <204023.c1345688040@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1345688040
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like this is an anti-pattern, essentially this overrides what the user provided `config` to enable a certain scenario. 
> 
> Python2 should really be getting phased out, not adding complexity to nixpkgs. I realize this is a personally maintained project from a contributor, but python2 well be soon 3 years EOL....
> 
> I guess I would like to see the python3 migration (or migration to another less-maintainer-and-downstream-burdensome language) be prioritized. 

I think it is fair to have this as a migration path, and give time to the maintainer to move it to Python 3. It is not a trivial task considering that `oilshell` (the project that `resholve` uses as a parser) is written in Python 2 with no plans to migrate to Python 3.
