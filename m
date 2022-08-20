From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NV_CONTROL (nvidia-settings) is non-functional
Date: Sat, 20 Aug 2022 11:38:44 +0000
Message-ID: <187543.c1221298912@nixpkgs.nixlore.dev>
In-Reply-To: <187543@nixpkgs.nixlore.dev>
References: <187543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187543#issuecomment-1221298912
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using the proprietary nvidia drivers, i.e. have you set the option `services.xserver.videoDrivers = ["nvidia"]`?

nvidia-settings works for me on nixos-unstable `762b003329510ea855b4097a37511eb19c7077f0` on a desktop pc.
