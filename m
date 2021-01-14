From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Thu, 14 Jan 2021 06:17:16 +0000
Message-ID: <106617.c759952545@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-759952545
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `firefox-bin`

## Speedometer
```
Iteration 1  39.27 runs/min
Iteration 2  39.73 runs/min
Iteration 3  39.12 runs/min
Iteration 4  39.30 runs/min
Iteration 5  37.57 runs/min
Iteration 6  38.02 runs/min
Iteration 7  33.87 runs/min
Iteration 8  34.18 runs/min
Iteration 9  34.64 runs/min
Iteration 10 38.75 runs/min
Arithmetic Mean:37.4 ± 1.7 (4.4%)
```
`~3.31%` mean improvement (over LTO)

## MotionMark 1.1
```
118.65
```
`~0.64%` improvement (over LTO)

## Size
```shell
$ du -L -sh /nix/store/69jn8rhrzlkgq48acqj0kw5xhzdav6vp-firefox-bin-84.0.2/
228M	/nix/store/69jn8rhrzlkgq48acqj0kw5xhzdav6vp-firefox-bin-84.0.2/
```
`~24.6%` worse (than LTO)
