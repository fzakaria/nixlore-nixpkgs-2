From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.8 -> 5.4.0
Date: Tue, 21 Jul 2020 17:28:40 +0000
Message-ID: <93570.c661999434@nixpkgs.nixlore.dev>
In-Reply-To: <93570@nixpkgs.nixlore.dev>
References: <93570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93570#issuecomment-661999434
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93570"`

Results:

```
cannot build derivation '/nix/store/s9bzj19ryknyq53348bv64srbn646zhh-env.drv': 4 dependencies couldn't be built
[72 built (3 failed), 860 copied (5742.0 MiB), 1309.2 MiB DL]
error: build of '/nix/store/s9bzj19ryknyq53348bv64srbn646zhh-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/93570
4 packages failed to build:
octave-jit purePackages.gplot sage sageWithDoc

56 packages built:
bpm-tools cubicsdr eplot feedgnuplot fityk fmbt gama gitstats gnuplot gnuplot_aquaterm gnuplot_qt gnuradio-with-packages gqrx gr-ais gr-gsm gr-limesdr gr-osmosdr image-analyzer iozone kde-cli-tools kdeplasma-addons kdev-php kdev-python kdevelop kdevelop-unwrapped kmenuedit krohnkite kwin-tiling libqalculate plasma5.khotkeys limesuite maxima maxima-ecl minc_widgets nasc octave octaveFull plasma-desktop plasma-workspace powerdevil systemsettings python27Packages.soapysdr-with-plugins python37Packages.soapysdr-with-plugins python38Packages.soapysdr-with-plugins qalculate-gtk qradiolink qtikz rofi-calc rtl_433 sdrangel soapysdr-with-plugins tsung urh wacomtablet welle-io wxmaxima

[0.0 MiB DL]
error: build log of '/nix/store/vnl4m2lcdh7a5xs45fq6ibrvn4326aq1-pure-gplot-0.1.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/2dkwar9fbs0a7mv2bv8x7wpgkf281pdg-sage-8.9.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/gfvjpjva8as88ivp21cb190k98gmmcfy-sage-8.9.drv' is not available

```
