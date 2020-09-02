From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: use poetry2nix for python build dependencies
Date: Wed, 02 Sep 2020 22:55:11 +0000
Message-ID: <96706.c686070052@nixpkgs.nixlore.dev>
In-Reply-To: <96706@nixpkgs.nixlore.dev>
References: <96706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96706#issuecomment-686070052
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the deed is done already, so not much point in reverting all the work. Bumping these mostly trivial packages won't be too much effort presumably. 

Also with `poetry2nix` we lose the test suites of the dependencies which are pretty extensive and thus a blessing when packaging python packages for nix.
