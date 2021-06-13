From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Sun, 13 Jun 2021 04:27:50 +0000
Message-ID: <101223.c860149350@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-860149350
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest version `93.0.910.5`, it says missing a shared library `libxshmfence.so.1`.
After providing the correspond package `xlibs.libxshmfence`, it crash and here is log:
```````log
[0613/122436.368641:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'microsoft-edge-dev' terminated by signal SIGTRAP (Trace or breakpoint trap)
```````
