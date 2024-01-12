From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.prefect: init at 2.14.13
Date: Fri, 12 Jan 2024 05:03:31 +0000
Message-ID: <260496.c1888439939@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496#issuecomment-1888439939
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `server_env` only [appears twice](https://github.com/search?q=repo%3APrefectHQ%2Fprefect%20server_env&type=code). I added something for `src/prefect/cli/dev.py`. Any additions are welcome if you want to switch to a patch or add something more for PYTHONPATH.
