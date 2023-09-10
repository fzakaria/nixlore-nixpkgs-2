From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Sun, 10 Sep 2023 10:29:47 +0000
Message-ID: <250435.c1712776667@nixpkgs.nixlore.dev>
In-Reply-To: <250435@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#issuecomment-1712776667
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran:

```
nixpkgs-review pr 253847 --build-args '--cores 1 --max-jobs 1' --post-result
```

And indeed running `hydra-check` with `python310Packages.python-mapnik` and `openroad` says these failures are already present on `master`. Merging.
