From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: use poetry2nix for python build dependencies
Date: Sun, 06 Sep 2020 19:00:29 +0000
Message-ID: <96706.c687870927@nixpkgs.nixlore.dev>
In-Reply-To: <96706@nixpkgs.nixlore.dev>
References: <96706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96706#issuecomment-687870927
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also with `poetry2nix` we lose the test suites of the dependencies which are pretty extensive and thus a blessing when packaging python packages for nix.

I wonder what the story with test-suites in poetry2nix is @adisbladis. They are probably disabled by default because python packages like to do network I/O in their tests?
