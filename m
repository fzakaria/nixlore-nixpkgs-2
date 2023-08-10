From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.setuptools-git-versioning: init at 1.13.5
Date: Thu, 10 Aug 2023 04:22:35 +0000
Message-ID: <248019.c1672532558@nixpkgs.nixlore.dev>
In-Reply-To: <248019@nixpkgs.nixlore.dev>
References: <248019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248019#issuecomment-1672532558
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that the tests pass on Python 3.11 now after adding `toml` to `nativeCheckInputs`. Let's kick it off again:

@ofborg build python310Packages.setuptools-git-versioning python311Packages.setuptools-git-versioning
