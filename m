From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skyfield: init at 1.42
Date: Mon, 05 Sep 2022 10:05:27 +0000
Message-ID: <161918.c1236799056@nixpkgs.nixlore.dev>
In-Reply-To: <161918@nixpkgs.nixlore.dev>
References: <161918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161918#issuecomment-1236799056
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! Could you try to add at least `pythonImportsCheck` to the packages if possible? Also explicitly adding `pytestCheckHook` to `checkInputs` is also good
