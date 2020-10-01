From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyelftools: 0.26 -> unstable-09-23
Date: Thu, 01 Oct 2020 16:50:52 +0000
Message-ID: <99202.c702264782@nixpkgs.nixlore.dev>
In-Reply-To: <99202@nixpkgs.nixlore.dev>
References: <99202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99202#issuecomment-702264782
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the whole explanation, platformio passes our packages to `mutliPkgs` for `buildFHSUserEnv`, which means that a 32bit version is being built. However, the 32 vs 64 bit difference is causing it to fail in the scenario
