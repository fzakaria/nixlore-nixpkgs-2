From: "jnsh" <jnsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Thu, 24 Mar 2022 15:31:09 +0000
Message-ID: <165216.c1077759059@nixpkgs.nixlore.dev>
In-Reply-To: <165216@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#issuecomment-1077759059
X-GitHub-Login: jnsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build sandbox does not have `/usr/bin/env` or `python3`, you need to patch the script:

I may be missing something about your build system, but wouldn't `python3` be already present in the build environment as a dependency for `meson`?
