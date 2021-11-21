From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 5.1.0 -> 5.2.0
Date: Sun, 21 Nov 2021 12:04:14 +0000
Message-ID: <146836.c974804232@nixpkgs.nixlore.dev>
In-Reply-To: <146836@nixpkgs.nixlore.dev>
References: <146836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146836#issuecomment-974804232
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146836` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnuradio3_8Packages.ais

  23 packages built:

- bambootracker
- cubicsdr
- djv
- gnss-sdr
- gnuradio3_8Packages.osmosdr
- gqrx
- muse
- openwebrx
- opl3bankeditor
- opn2bankeditor
- pothos
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- qradiolink
- rtaudio
- rtl_433
- sdrangel
- sdrpp
- soapyaudio
- soapysdr-with-plugins
- vcv-rack
- welle-io
- zrythm

---

`gnuradio3_8Packages.ais` failure looks unrelated:
> ```
> builder for '/nix/store/ws5s2hdq8fs5zdhayda700r02l9wfl6i-gr-ais-2020-08-13.drv' failed with exit code 1; last 10 log lines:
>     be NOT FOUND.  Reason given by package:
>   
>     The following imported targets are referenced, but are missing:
>     gnuradio::gnuradio-runtime
>   
>   
>   
>   -- Configuring incomplete, errors occurred!
>   See also "/build/source/build/CMakeFiles/CMakeOutput.log".
>   See also "/build/source/build/CMakeFiles/CMakeError.log".
> ```
Tested using it via BambooTracker (testing backends, different devices & sample rates), works fine.
