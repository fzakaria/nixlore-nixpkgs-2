From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Tue, 07 Jun 2022 06:43:41 +0000
Message-ID: <175212.c1148260264@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1148260264
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work yet. Now it segfaults in libusb. Likely due to this:
https://bugs.archlinux.org/task/74240
https://github.com/libusb/libusb/issues/1038
https://github.com/libusb/libusb/commit/7cc06ea5c7c3b36801421a6be17b51b92c1bc05a
