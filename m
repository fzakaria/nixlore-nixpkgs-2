From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-lightning: fix build, add deps
Date: Sat, 23 Apr 2022 04:59:24 +0000
Message-ID: <168406.c1107362214@nixpkgs.nixlore.dev>
In-Reply-To: <168406@nixpkgs.nixlore.dev>
References: <168406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168406#issuecomment-1107362214
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is currently failing due to this release specifying an exact point release of `setuptools` -- need to either update `pytorch-lightning` or jailbreak `setuptools` in `requirements.txt`.
