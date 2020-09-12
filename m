From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Sat, 12 Sep 2020 11:21:25 +0000
Message-ID: <97658.c691472765@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691472765
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bash-completion package test suite s very flakey and the test suite sometimes randomly takes hours on
my machine.

We should just completely disable the test suite on that package. It's a
recurring issue and totally unrelated to this PR.

I was wanting to make a pr for this for quite some time now but I keep
forgetting.

On Sat, Sep 12, 2020, 12:50 Moritz Hedtke <notifications@github.com> wrote:

> builder for '/nix/store/5i38nzfljv8hnxj1ck453x0id1d3zr3f-bash-completion-2.10.drv' failed with exit code 1; last 10 log lines:
>     /build/source/test/t/unit/test_unit_variables.py:39: PytestUnknownMarkWarning: Unknown pytest.mark.complete - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/latest/mark.html
>       @pytest.mark.complete(": ${#___v")
>
>   -- Docs: https://docs.pytest.org/en/latest/warnings.html
>   =========================== short test summary info ============================
>   FAILED test/t/test_installpkg.py::TestInstallpkg::test_3 - AssertionError: as...
>   ERROR test/t/test_installpkg.py::TestInstallpkg::test_2 - pexpect.exceptions....
>   ERROR test/t/test_installpkg.py::TestInstallpkg::test_4 - AssertionError: Error running "cd 'slackware/home'": exit status=130, output="
>   ERROR test/t/test_installpkg.py::TestInstallpkg::test_4 - AssertionError: Env...
>   = 1 failed, 959 passed, 411 skipped, 22 xfailed, 1 xpassed, 1326 warnings, 3 errors in 904.55s (0:15:04) =
>
> anyone any ideas? (this was at the point I commented - I will retry with
> the current commit). btw I'm using home-manager, nix-unstable and flakes
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691468164>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIZ2W64NL2YCDJEPVU3SFNG65ANCNFSM4RFAXMFQ>
> .
>
