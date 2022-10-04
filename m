From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 01:28:50 +0000
Message-ID: <194308.c1266284566@nixpkgs.nixlore.dev>
In-Reply-To: <194308@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#issuecomment-1266284566
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a test failure in `python310Packages.build` (`test_main#test_venv_fail`) that looks related to colors being present when they shouldn't be.
