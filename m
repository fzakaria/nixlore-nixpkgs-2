From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpir: fix build with clang 16
Date: Fri, 08 Sep 2023 20:12:21 +0000
Message-ID: <254015.c1712172625@nixpkgs.nixlore.dev>
In-Reply-To: <254015@nixpkgs.nixlore.dev>
References: <254015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254015#issuecomment-1712172625
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 254015` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  36 packages failed to build:

- python310Packages.qiskit
- python310Packages.qiskit-aer
- python310Packages.qiskit-aer.dist
- python310Packages.qiskit-finance
- python310Packages.qiskit-finance.dist
- python310Packages.qiskit-ibmq-provider
- python310Packages.qiskit-ibmq-provider.dist
- python310Packages.qiskit-ignis
- python310Packages.qiskit-ignis.dist
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-machine-learning.dist
- python310Packages.qiskit-nature
- python310Packages.qiskit-nature.dist
- python310Packages.qiskit-optimization
- python310Packages.qiskit-optimization.dist
- python310Packages.qiskit-terra
- python310Packages.qiskit-terra.dist
- python310Packages.qiskit.dist
- python310Packages.symengine
- python310Packages.symengine.dist
- python311Packages.qiskit-aer
- python311Packages.qiskit-aer.dist
- python311Packages.qiskit-finance
- python311Packages.qiskit-finance.dist
- python311Packages.qiskit-ibmq-provider
- python311Packages.qiskit-ibmq-provider.dist
- python311Packages.qiskit-ignis
- python311Packages.qiskit-ignis.dist
- python311Packages.qiskit-nature
- python311Packages.qiskit-nature.dist
- python311Packages.qiskit-optimization
- python311Packages.qiskit-optimization.dist
- python311Packages.qiskit-terra
- python311Packages.qiskit-terra.dist
- python311Packages.symengine
- python311Packages.symengine.dist

  41 packages built:

- antic
- arb
- calcium
- cantor (libsForQt5.cantor ,plasma5Packages.cantor)
- flint
- gfan
- gnss-sdr
- gnuradio
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_8Packages.rds
- gnuradio3_9
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradio3_9Packages.gnuradio
- gnuradio3_9Packages.grnet
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- gnuradioPackages.gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- kmymoney
- labplot
- libsForQt5.alkimia (plasma5Packages.alkimia)
- mpir
- polymake
- pynac
- qradiolink
- sage
- sageWithDoc
- singular
- symengine
