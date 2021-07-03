From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{textfsm,hijri-converrter,token-bucket}: update
Date: Sat, 03 Jul 2021 19:21:45 +0000
Message-ID: <128904.c873458025@nixpkgs.nixlore.dev>
In-Reply-To: <128904@nixpkgs.nixlore.dev>
References: <128904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128904#issuecomment-873458025
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15, looks like `python39Packages.token-bucket` is a little flaky, failing on `test_conforming_ratio` occasionally
```
>       assert target_ratio < actual_ratio < ratio_max
E       assert 0.698 < 0.62
```
