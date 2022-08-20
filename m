From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: '__config' file not found and __functional_base with <angled> include; use "quotes" instead and no template named 'unary_function'; did you mean 'binary_function'?
Date: Sat, 20 Aug 2022 11:52:38 +0000
Message-ID: <187111.c1221300858@nixpkgs.nixlore.dev>
In-Reply-To: <187111@nixpkgs.nixlore.dev>
References: <187111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187111#issuecomment-1221300858
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this is a nixpkgs bug. Your bug report is hardly actionable for the following reason:
> 
>     * your `env.nix` contains paths to hour home directory (`/home/prehonor/CLionProjects/EQL5`), which might influence your build.
> 
>     * smokeqt has neither readme nor installation instructions. How are we supposed to build it?
> 
>     * smokeqt has been last updated 2 years ago; building it with newest compilers and libraries from nixpkgs may by a problem. Perhaps smokeqt requires older versions, but it's hard to tell without README.
> 
>     * Mixing C++ stuff compiled by different compilers (gcc and clang) is often problematic.
> 
> 
> I suggest narrowing the scope you this issue a bit.

There is simple guide  from https://github.com/commonqt/commonqt5,
