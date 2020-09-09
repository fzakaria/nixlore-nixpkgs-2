From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: use poetry2nix for python build dependencies
Date: Wed, 09 Sep 2020 15:01:44 +0000
Message-ID: <96706.c689621267@nixpkgs.nixlore.dev>
In-Reply-To: <96706@nixpkgs.nixlore.dev>
References: <96706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96706#issuecomment-689621267
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder what the story with test-suites in poetry2nix is

Poetry only puts run-time dependencies in `poetry.lock`, that's why we're defaulting to disabled tests.
