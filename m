From: "charlie-collard" <charlie-collard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.datasette-leaflet: init at 0.2.2
Date: Sun, 17 Apr 2022 20:03:38 +0000
Message-ID: <169025.c1100941426@nixpkgs.nixlore.dev>
In-Reply-To: <169025@nixpkgs.nixlore.dev>
References: <169025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169025#issuecomment-1100941426
X-GitHub-Login: charlie-collard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff when I add `checkInputs = [ pytestCheckHook pytest-asyncio sqlite-utils ];`, it fails with no tests ran. I believe this is because the package on PyPI doesn't include the test files.

Would it be better to pull the package using `fetchFromGithub` so that the tests can be run?
