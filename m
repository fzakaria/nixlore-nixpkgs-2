From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-jupyterlab_server-2.12.0 tests failing
Date: Mon, 06 Jun 2022 15:56:15 +0000
Message-ID: <176525.c1147608606@nixpkgs.nixlore.dev>
In-Reply-To: <176525@nixpkgs.nixlore.dev>
References: <176525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176525#issuecomment-1147608606
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now stopped and restarted the nix daemon. Sandboxing seems to make things worse

Without sandboxing, I get: `FAILED (skips=2019, failures=10, errors=100, successes=9009)`

With sandboxing, I get: `FAILED (skips=2102, failures=21, errors=677, successes=8370)`
