From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Fri, 07 May 2021 20:42:19 +0000
Message-ID: <121648.c834761730@nixpkgs.nixlore.dev>
In-Reply-To: <121648@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#issuecomment-834761730
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in latest push:
- disabled all packages on Python < 3.6 (that's the minimum version for all of them)
- set `format` explicitly, ahead of #115272
- used `pname` as repository name where `repo == pname`
- added missing build dependencies to `jupytext` (not that we are hitting a code path that uses them, somehow)
