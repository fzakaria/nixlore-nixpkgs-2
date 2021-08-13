From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.distro: 1.5.0 -> 1.6.0
Date: Fri, 13 Aug 2021 13:56:45 +0000
Message-ID: <132300.c898475528@nixpkgs.nixlore.dev>
In-Reply-To: <132300@nixpkgs.nixlore.dev>
References: <132300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132300#issuecomment-898475528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cerbot:
```
E       DeprecationWarning: distro.linux_distribution() is deprecated. It should only be used as a compatibility shim with Python's platform.linux_distribution(). Please use distro.id(), distro.version() and distro.name() instead.
....
================= 154 failed, 800 passed, 20 skipped in 31.39s =================
```
conan:
```
> ERROR: Could not find a version that satisfies the requirement distro<=1.5.0,>=1.0.2 (from conan) (from versions: none)
> ERROR: No matching distribution found for distro<=1.5.0,>=1.0.2
```
awcli:
```
> ERROR: Could not find a version that satisfies the requirement distro<1.6.0,>=1.5.0 (from awscli) (from versions: none)
> ERROR: No matching distribution found for distro<1.6.0,>=1.5.0
```
paperwork:
```
tex/latex/lm/omxlmex.fd)

LaTeX Warning: No \author given.

[1{/nix/store/cdh1dzrpzr1xak5lrdgf0rs99rnmvnm0-texlive-combined-2021/share/texm
f-var/fonts/map/pdftex/updmap/pdftex.map} <./data/intro.png>]
Overfull \hbox (9.68018pt too wide) in paragraph at lines 60--61
 [][]

Underfull \hbox (badness 1348) in paragraph at lines 63--68
error: [json.exception.type_error.316] invalid UTF-8 byte at index 35: 0xFC
```
