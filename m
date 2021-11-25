From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake8-polyfill: fix build
Date: Thu, 25 Nov 2021 14:56:14 +0000
Message-ID: <147332.c979280353@nixpkgs.nixlore.dev>
In-Reply-To: <147332@nixpkgs.nixlore.dev>
References: <147332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147332#issuecomment-979280353
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@arkivm, why not switch to https://github.com/pycqa/flake8-polyfill altogether? Currently specified [homepage](https://gitlab.com/pycqa/flake8-polyfill) states:~~
> This has migrated to GitHub.com/pycqa/flake8-polyfill

Fresh version builds (https://github.com/AleXoundOS/nixpkgs/commit/42944c204cba81016504e58784fb5160b7e59d42) fine and does not require patching.
