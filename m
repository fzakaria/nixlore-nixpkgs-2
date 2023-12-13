From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PythonPackages.randomgen: init at 1.23.1
Date: Wed, 13 Dec 2023 23:23:32 +0000
Message-ID: <233173.r1780644045@nixpkgs.nixlore.dev>
In-Reply-To: <233173@nixpkgs.nixlore.dev>
References: <233173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233173#pullrequestreview-1780644045
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, according to PyPI, at least Python 3.8 is required, which should be reflected in the package (e.g. using `disabled = pythonOlder "3.8";`) somewhere.

Other than these, LGTM
