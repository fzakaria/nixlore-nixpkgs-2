From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.cfn-lint: fix importlib-resources version bounds
Date: Sun, 13 Sep 2020 01:40:12 +0000
Message-ID: <97762.c691589453@nixpkgs.nixlore.dev>
In-Reply-To: <97762@nixpkgs.nixlore.dev>
References: <97762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97762#issuecomment-691589453
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing as we're now patching the source, would you be able to add a `pythonImportsCheck =` seeing as we don't have tests enabled here? It's better than nothing.
