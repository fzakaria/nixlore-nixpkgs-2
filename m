From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Thu, 29 Apr 2021 10:45:46 +0000
Message-ID: <120526.c829127571@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-829127571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, that makes total sense. Pybluez opens an AF_BLUETOOTH socket from within Python. The Bluetooth LE tracker shelves out to hcitool, which likely does the same, but is doomed, given that hcitool was deprecated back in 2017. Home-assistant upstream will surely take notice when Debian 11 is released.
