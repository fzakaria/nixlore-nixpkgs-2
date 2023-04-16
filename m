From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sun, 16 Apr 2023 01:47:05 +0000
Message-ID: <226300.c1510018662@nixpkgs.nixlore.dev>
In-Reply-To: <226300@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#issuecomment-1510018662
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226300` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev

  8 packages built:

- gnuradio
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev

Error message:
```
gr-osmosdr> CMake Error at /nix/store/82wfvg0d05n44qfdqm0bb6wnz5fa7sdz-gnuradio-3.9.8.0/lib/cmake/gnuradio/gnuradio-blocksTargets.cmake:61 (set_target_properties):
gr-osmosdr>   The link interface of target "gnuradio::gnuradio-blocks" contains:
gr-osmosdr>
gr-osmosdr>     sndfile::sndfile
gr-osmosdr>
gr-osmosdr>   but the target was not found.  Possible reasons include:
gr-osmosdr>
gr-osmosdr>     * There is a typo in the target name.
gr-osmosdr>     * A find_package call is missing for an IMPORTED target.
gr-osmosdr>     * An ALIAS target is missing.
gr-osmosdr>
gr-osmosdr> Call Stack (most recent call first):
gr-osmosdr>   /nix/store/82wfvg0d05n44qfdqm0bb6wnz5fa7sdz-gnuradio-3.9.8.0/lib/cmake/gnuradio/gnuradio-blocksConfig.cmake:14 (include)
gr-osmosdr>   /nix/store/82wfvg0d05n44qfdqm0bb6wnz5fa7sdz-gnuradio-3.9.8.0/lib/cmake/gnuradio/GnuradioConfig.cmake:104 (include)
gr-osmosdr>   CMakeLists.txt:45 (find_package)
gr-osmosdr>
```
