From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.locust: init at 2.14.1
Date: Sat, 14 Jan 2023 20:29:31 +0000
Message-ID: <199746.c1382909632@nixpkgs.nixlore.dev>
In-Reply-To: <199746@nixpkgs.nixlore.dev>
References: <199746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199746#issuecomment-1382909632
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was Tox complaining that mypy could not be installed. I modified the derivation to install it, then mypy complained that the tests did not pass.

This should be rebased on current master, upgraded to latest locustio, then I will review it again.
