From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-rerunfailures:_10.3_?= =?utf-8?q?=E2=86=92_11.0?=
Date: Wed, 01 Feb 2023 01:27:16 +0000
Message-ID: <213866.c1411314171@nixpkgs.nixlore.dev>
In-Reply-To: <213866@nixpkgs.nixlore.dev>
References: <213866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213866#issuecomment-1411314171
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, @mweinelt!

> We need to propagate `packaging`.

I guess that means it has to go into `propagatedBuildInputs`? (And why is that? Isn't `packaging` used for — well — packaging? Why would dependents need it, too?)

> Ignore `importlib-metadata`, we don't support versions older than 3.8 anymore.

Does that mean that `disabled = pythonOlder "3.7";` can (and should) be omitted?
