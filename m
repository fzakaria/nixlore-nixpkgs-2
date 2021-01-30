From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.5.6 -> 2.5.7
Date: Sat, 30 Jan 2021 17:15:33 +0000
Message-ID: <111208.c770246078@nixpkgs.nixlore.dev>
In-Reply-To: <111208@nixpkgs.nixlore.dev>
References: <111208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111208#issuecomment-770246078
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 111208` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- geoclue2
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/tom/.cache/nixpkgs-review/pr-111208-1/build.nix
error: --- Error --- nix-daemon
builder for '/nix/store/v3b32x3hnm7wd1jdxxxsxg2wxsngfr9d-tracker-3.0.1.drv' failed with exit code 1; last 10 log lines:
  10/31 tracker:functional / notifier                   FAIL           2.81s (killed by signal 8 SIGFPE)

  Ok:                 30
  Expected Fail:      0
  Fail:               1
  Unexpected Pass:    0
  Skipped:            0
  Timeout:            0

  Full log written to /build/tracker-3.0.1/build/meson-logs/testlog.txt
error: --- Error --- nix-daemon
```
