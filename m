From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] python3Packages.onnx: 1.12.0 -> 1.13.0
Date: Sun, 05 Feb 2023 13:35:33 +0000
Message-ID: <214742.c1417860293@nixpkgs.nixlore.dev>
In-Reply-To: <214742@nixpkgs.nixlore.dev>
References: <214742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214742#issuecomment-1417860293
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nvd.nist.gov/vuln/detail/CVE-2022-25882

Patching isn't very practical as we build this from pre-pybind-processed source, so bumping seems the best option.

`nixpkgs-review` reveals no new failures for me, macos 10.15 & nixos x86_64
