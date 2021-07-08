From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix CMAKE_INSTALL_LIBDIR for runtime module loading
Date: Thu, 08 Jul 2021 06:13:49 +0000
Message-ID: <129576.c876159812@nixpkgs.nixlore.dev>
In-Reply-To: <129576@nixpkgs.nixlore.dev>
References: <129576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129576#issuecomment-876159812
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 packages marked as broken and skipped:
gnuradio3_7Packages.ais gnuradio3_7Packages.gsm gnuradio3_7Packages.limesdr gnuradio3_7Packages.osmosdr

30 packages built:
cubicsdr gnss-sdr gnuradio gnuradio3_8Packages.ais gnuradio3_8Packages.limesdr gnuradio3_8Packages.osmosdr gnuradioMinimal gnuradioPackages.gnuradio gqrx limesuite pothos python38Packages.soapysdr python38Packages.soapysdr-with-plugins python39Packages.soapysdr python39Packages.soapysdr-with-plugins qradiolink rtl_433 sdrangel soapyairspy soapyaudio soapybladerf soapyhackrf soapyremote soapyrtlsdr soapysdr soapysdr-with-plugins soapysdrplay soapyuhd urh welle-io

It gave up due to sdrplay being unfree, oops. But dependencies seem to build fine :).
