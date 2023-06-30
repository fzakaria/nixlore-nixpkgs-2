From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysubs2: init at 1.6.1
Date: Fri, 30 Jun 2023 01:48:06 +0000
Message-ID: <238877.c1614003070@nixpkgs.nixlore.dev>
In-Reply-To: <238877@nixpkgs.nixlore.dev>
References: <238877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238877#issuecomment-1614003070
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `mypy` and `pytest-cov` aren't actually needed, despite being listed in `requirements-dev.txt`. I've removed them.
