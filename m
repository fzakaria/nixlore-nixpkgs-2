From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradioPackages.osmosdr: enable for gnuradio 3.10
Date: Sun, 16 Apr 2023 13:30:36 +0000
Message-ID: <226300.c1510382272@nixpkgs.nixlore.dev>
In-Reply-To: <226300@nixpkgs.nixlore.dev>
References: <226300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226300#issuecomment-1510382272
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226300` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev

  11 packages built:

- gnuradio
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_9
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradio3_9Packages.gnuradio
- gnuradio3_9Packages.grnet
- gnuradioPackages.gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev

Error message:
```
gr-osmosdr> -- Building for version: 0.2.0.0 / 0.2.0
gr-osmosdr> -- Using install prefix: /nix/store/iymczrkamgxbiyysx86drv2g8hlv6spc-gr-osmosdr-0.2.4
gr-osmosdr> -- Configuring done
gr-osmosdr> CMake Error at /nix/store/ysyllqy52k4rdvpsjh16k2qnfdc06wks-gnuradio-3.9.8.0/lib/cmake/gnuradio/gnuradio-blocksTargets.cmake:61 (set_target_properties):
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
```
