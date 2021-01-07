From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladeRF: unbreak the build
Date: Thu, 07 Jan 2021 01:48:16 +0000
Message-ID: <108595.c755830876@nixpkgs.nixlore.dev>
In-Reply-To: <108595@nixpkgs.nixlore.dev>
References: <108595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108595#issuecomment-755830876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108595` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- gr-ais: log was empty
- gr-gsm: log was empty
- gr-osmosdr: log was empty
- qradiolink: log was empty

12 packages built:

- cubicsdr
- dump1090
- gqrx
- libbladeRF
- python37Packages.soapysdr-with-plugins
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- soapybladerf
- soapysdr-with-plugins
- welle-io

build failures are unrelated and due to python 2.7 cffi not building which is fixed on staging next IIRC.
