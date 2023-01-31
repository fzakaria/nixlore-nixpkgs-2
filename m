From: "charlesbaynham" <charlesbaynham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python env: pip behaves as if in a virtualenv when it isn't
Date: Tue, 31 Jan 2023 10:58:49 +0000
Message-ID: <201037.c1410152861@nixpkgs.nixlore.dev>
In-Reply-To: <201037@nixpkgs.nixlore.dev>
References: <201037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201037#issuecomment-1410152861
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry for the slow reply. What problems would you expect? From https://docs.python.org/3/library/sys.html#sys.base_prefix it looks like `base_prefix` should only differ from `prefix` and `exec_prefix` if in a virtual environment, which Nix environments are not.
