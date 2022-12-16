From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R,rPackages: R 4.2.1 -> 4.2.2
Date: Fri, 16 Dec 2022 21:36:34 +0000
Message-ID: <206157.r1221495421@nixpkgs.nixlore.dev>
In-Reply-To: <206157@nixpkgs.nixlore.dev>
References: <206157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206157#pullrequestreview-1221495421
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of new failures on aarch64-linux, but they mostly seem to be related to `grpc` failing to build.

It looks like the cnvkit issue on Darwin is the only outstanding thing here?
