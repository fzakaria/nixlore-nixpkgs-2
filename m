From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jsonrpc{client,server}: init at {3.3.6,4.1.3}
Date: Sat, 06 Jun 2020 06:49:52 +0000
Message-ID: <89549.c639997173@nixpkgs.nixlore.dev>
In-Reply-To: <89549@nixpkgs.nixlore.dev>
References: <89549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89549#issuecomment-639997173
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked the PR to checkout from GitHub not PyPI (so the `tests` subfolder is included) and added `checkPhase = "pytest";` to each package.
