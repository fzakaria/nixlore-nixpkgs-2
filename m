From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: fix build on darwin
Date: Tue, 11 May 2021 18:22:24 +0000
Message-ID: <122604.c838950326@nixpkgs.nixlore.dev>
In-Reply-To: <122604@nixpkgs.nixlore.dev>
References: <122604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122604#issuecomment-838950326
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting there on darwin:

Result of `nixpkgs-review pr 122604` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- pynac
- singular

  5 packages built:

- arb
- flint
- python38Packages.symengine
- python39Packages.symengine
- symengine
