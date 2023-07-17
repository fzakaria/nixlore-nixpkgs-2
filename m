From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: fix darwin build
Date: Mon, 17 Jul 2023 13:40:09 +0000
Message-ID: <243817.c1638168346@nixpkgs.nixlore.dev>
In-Reply-To: <243817@nixpkgs.nixlore.dev>
References: <243817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243817#issuecomment-1638168346
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243817` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- openwebrx
- openwebrx.dist

  1 package failed to build:

- welle-io

  16 packages built:

- cubicsdr
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- limesuite
- python310Packages.soapysdr-with-plugins
- python311Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- sigdigger
- soapysdr-with-plugins
- suscan

welle-io tries to write in `/Applications` during the build process, so the failure is definitely not related to this change.
