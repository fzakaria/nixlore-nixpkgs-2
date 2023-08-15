From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Tue, 15 Aug 2023 20:48:01 +0000
Message-ID: <248972.c1679591185@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1679591185
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @OPNA2608  thanks for taking a look at this and for the suggestions. Packaging this app isn't the standard affair so I wasn't really sure how best to handle the multiple executables. I took some cues from:

https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/networking/p2p/deluge/default.nix
and
https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/networking/onionshare/default.nix

If you think splitting things up as per your patch is the best, then LGTM. 🥇  Also, thanks for the tip for the systemd.packages.

I was previously a maintainer for gkraken before launching this project, so as far as co-maintaining these packages goes: yes! 😃
