From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Sun, 11 Dec 2022 23:09:47 +0000
Message-ID: <204023.c1345684642@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1345684642
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this is an anti-pattern, essentially this overrides what the user provided `config` to enable a certain scenario. 

Python2 should really be getting phased out, not adding complexity to nixpkgs. I realize this is a personally maintained project from a contributor, but python2 will be soon 3 years EOL....

I guess I would like to see the python3 migration (or migration to another less-maintainer-and-downstream-burdensome language) be prioritized.
