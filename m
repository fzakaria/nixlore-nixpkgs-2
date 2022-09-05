From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skyfield: init at 1.42
Date: Mon, 05 Sep 2022 15:45:57 +0000
Message-ID: <161918.c1237232358@nixpkgs.nixlore.dev>
In-Reply-To: <161918@nixpkgs.nixlore.dev>
References: <161918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161918#issuecomment-1237232358
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice work! Could you try to add at least `pythonImportsCheck` to the packages if possible? Also explicitly adding `pytestCheckHook` to `checkInputs` is also good

I can add `pythonImportsCheck`, but not `pytestCheckHook` as none of the packages work with `pytest`, they use `assay` instead.
