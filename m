From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.unrardll: fix build on darwin
Date: Thu, 06 Oct 2022 01:25:02 +0000
Message-ID: <194596.c1269184595@nixpkgs.nixlore.dev>
In-Reply-To: <194596@nixpkgs.nixlore.dev>
References: <194596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194596#issuecomment-1269184595
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
Unfortunately this seems to be not enough for intel:
> error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/d6bmi8s5rm1gqj1wwxkphvl1p7gjpbv0-python3.10-unrardll-0.1.5/lib/python3.10/site-packages/unrardll/unrar.cpython-310-darwin.so (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
