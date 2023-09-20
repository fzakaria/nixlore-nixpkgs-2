From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.scipy: use pytestCheckHook && python3.pkgs.numpy: small cleanup
Date: Wed, 20 Sep 2023 19:48:44 +0000
Message-ID: <255607.c1728334461@nixpkgs.nixlore.dev>
In-Reply-To: <255607@nixpkgs.nixlore.dev>
References: <255607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255607#issuecomment-1728334461
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built scipy locally, and tests seem to take long, but I'm not sure. Having another eye on this would be nice. `pytest-xdist` is used, and `-m not\\ slow` is also used, like in Numpy.
