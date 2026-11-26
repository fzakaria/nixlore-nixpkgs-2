From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyocera: build reversed `rastertokpsl` from source, add models
Date: Thu, 26 Nov 2026 09:21:33 +0000
Message-ID: <209561.c7187847383@nixpkgs.nixlore.dev>
In-Reply-To: <209561@nixpkgs.nixlore.dev>
References: <209561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209561#issuecomment-7187847383
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- On rebase, CMake 4 needs `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` and GCC rejects the undeclared `sigset` (`signal` works); with both, it builds.
- The pinned rev is from `Fe-Ti/rastertokpsl-re`; set `owner = "Fe-Ti"`.
