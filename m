From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Thu, 03 Mar 2022 12:10:01 +0000
Message-ID: <162538.c1057979936@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#issuecomment-1057979936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://shells.darmstadt.ccc.de/~hexa/1746506.html

- sphinx fixed by dropping docutils upgrade
- aiohttp fixed by disabling tests that trigger deprecation warnings in pytest 7
- pytest on python3.10 by dropping a patch that wasn't required anymore

will trigger another eval shortly
