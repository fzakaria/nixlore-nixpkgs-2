From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral-gui: fix build by using compatible maestral library
Date: Mon, 01 Aug 2022 04:12:09 +0000
Message-ID: <184177.c1200675760@nixpkgs.nixlore.dev>
In-Reply-To: <184177@nixpkgs.nixlore.dev>
References: <184177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184177#issuecomment-1200675760
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just use `overridePackages` together with `overridePythonAttrs` instead of duplicating everything.
