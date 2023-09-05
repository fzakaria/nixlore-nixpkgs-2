From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Tue, 05 Sep 2023 15:38:11 +0000
Message-ID: <250435.c1706856418@nixpkgs.nixlore.dev>
In-Reply-To: <250435@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#issuecomment-1706856418
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bear` fails on darwin with:
```
clang-11: error: invalid Xarch argument: '-Xarch_x86_64 -Xarch_arm64', options requiring arguments are unsupported
```
but that doesn't look related to this PR.
`hal-hardware-analyzer` is also broken on darwin, but that was the case before as well.

Is anything in the way of merging this one?
