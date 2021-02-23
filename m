From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 85.0.2 -> 86.0; firefox-esr: 78.7.1esr -> 78.8.0esr; rust-cbindgen: 0.15.0 -> 0.17.0
Date: Tue, 23 Feb 2021 19:56:22 +0000
Message-ID: <114152.c784470332@nixpkgs.nixlore.dev>
In-Reply-To: <114152@nixpkgs.nixlore.dev>
References: <114152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114152#issuecomment-784470332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a problem with our `env_var_for_system_dir.patch` patchset as @ajs124 reported to me. I haven't dug deeper into this and I'm doing some recreational activies now. Will be looking into this later tonight or tomorrow unless someone finds a solution before then.
```
19:40 <ajs124> firefox-unwrapped> /build/firefox-86.0/toolkit/xre/nsXREDirProvider.cpp:308:25: error: use of undeclared identifier 'PR_GetEnv'
```
Firefox ESR looks good to me though.
