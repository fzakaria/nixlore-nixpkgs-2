From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dictdDBs.wiktionary, dictdDBs.wordnet: make independent of CPython2
Date: Tue, 10 Jan 2023 23:18:54 +0000
Message-ID: <204099.c1378022595@nixpkgs.nixlore.dev>
In-Reply-To: <204099@nixpkgs.nixlore.dev>
References: <204099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204099#issuecomment-1378022595
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, PyPy2 bootstrapped from upstream binary distribution has been merged. _That_ should not fail to evaluate, upstream exists and I would actually trust a script in PyPy2 more than hunting the ever-slightly-shifting Python3.x (although this script is probably simple enough not to be hit)…
