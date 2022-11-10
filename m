From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopep8: replace toml with tomli
Date: Thu, 10 Nov 2022 20:50:11 +0000
Message-ID: <200578.c1310876854@nixpkgs.nixlore.dev>
In-Reply-To: <200578@nixpkgs.nixlore.dev>
References: <200578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200578#issuecomment-1310876854
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python-lsp-server` requires `"setuptools_scm[toml]>=3.4.3"`, so I think we need to add `toml` to its dependencies now that autopep8 no longer implicitly provides it?
