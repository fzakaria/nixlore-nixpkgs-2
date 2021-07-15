From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Thu, 15 Jul 2021 18:42:19 +0000
Message-ID: <129950.c880928474@nixpkgs.nixlore.dev>
In-Reply-To: <129950@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#issuecomment-880928474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129950` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.osmosdr

  18 packages failed to build and are new build failures:

- cubicsdr: log was empty
- gnss-sdr: log was empty
- gnuradio3_8Packages.ais: log was empty
- gnuradio3_8Packages.osmosdr: log was empty
- gqrx: log was empty
- klog: log was empty
- pothos: log was empty
- python38Packages.soapysdr-with-plugins: log was empty
- python39Packages.soapysdr-with-plugins: log was empty
- qradiolink: log was empty
- qsstv: log was empty
- rtl_433: log was empty
- sdrangel: log was empty
- soapyaudio: log was empty
- soapysdr-with-plugins: log was empty
- tlf: log was empty
- welle-io: log was empty
- xlog: log was empty

5 packages built:

- cqrlog
- direwolf
- fldigi
- gpredict
- hamlib

---

I think this is causing some breakages.
