From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpir: fix darwin
Date: Tue, 11 May 2021 16:27:34 +0000
Message-ID: <122593.c838786418@nixpkgs.nixlore.dev>
In-Reply-To: <122593@nixpkgs.nixlore.dev>
References: <122593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122593#issuecomment-838786418
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this fixes mpir, but there's still an uphill battle to get all of these downstream packages building for darwin

Result of `nixpkgs-review pr 122593` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- arb
- flint
- gnuradio
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.rds
- gnuradioMinimal
- gnuradioPackages.gnuradio
- pynac
- python38Packages.symengine
- python39Packages.symengine
- singular
- symengine

  2 packages built:

- gfan
- mpir
