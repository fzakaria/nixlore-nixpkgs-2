From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytestCheckHook: Switch from `python -m pytest` to simply `pytest`?
Date: Fri, 14 Nov 2025 22:26:01 +0000
Message-ID: <255262.c3534903483@nixpkgs.nixlore.dev>
In-Reply-To: <255262@nixpkgs.nixlore.dev>
References: <255262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-3534903483
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to package https://github.com/andreasgerstmayr/fava-portfolio-returns/, I ran into `import file mismatch` errors. Is it related?

The `cd $out` workaround _did_work in running the tests (with a couple test failures now that we're running them outside the source tree...). However both `pytest` and `python -m pytest` fail with that error.
