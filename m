From: "krzygorz" <krzygorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.numba: add setuptools dependency
Date: Mon, 08 Feb 2021 19:57:29 +0000
Message-ID: <112426.c775405100@nixpkgs.nixlore.dev>
In-Reply-To: <112426@nixpkgs.nixlore.dev>
References: <112426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112426#issuecomment-775405100
X-GitHub-Login: krzygorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I tried building the package with `pythonImportsCheck = [ "numba" ];` and *no* `setuptools` in `propagatedBuildInputs` but it didn't give me an error.
