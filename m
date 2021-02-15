From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HDMI display stucks on `Starting Kernel ...` on Raspberry Pi 3 Model B V1.2
Date: Mon, 15 Feb 2021 11:35:52 +0000
Message-ID: <104609.c779163889@nixpkgs.nixlore.dev>
In-Reply-To: <104609@nixpkgs.nixlore.dev>
References: <104609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104609#issuecomment-779163889
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem recently. I had to `boot.kernelPackages = pkgs.linuxPackages_4_19;`. I never tried any more recent kernels.
