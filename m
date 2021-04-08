From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deselect specific test case in specific file using pytestCheckHook
Date: Thu, 08 Apr 2021 04:04:33 +0000
Message-ID: <118770.c815429122@nixpkgs.nixlore.dev>
In-Reply-To: <118770@nixpkgs.nixlore.dev>
References: <118770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118770#issuecomment-815429122
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People most likely jump onto the `disabledTests` or, before that existed, the `-k test_foo` bandwagon without thinking too much about the possible side-effects.

Which is still a significant improvement from no tests.

However, I think it would be nice for upstream to support an offline use case with markers. Or another option would be a way to fetch the test resources before running the tests.

Also, we can always just revert back to using `pytest` with `checkPhase`. In most cases, the current pytestCheckHook is more than sufficient.
