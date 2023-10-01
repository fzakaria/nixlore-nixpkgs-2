From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix wait-online on networking.useDHCP default configuration
Date: Sun, 01 Oct 2023 07:07:39 +0000
Message-ID: <258345.c1741985013@nixpkgs.nixlore.dev>
In-Reply-To: <258345@nixpkgs.nixlore.dev>
References: <258345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258345#issuecomment-1741985013
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggestion that the systemd devs gave was to set `anyInterface` to true by default then stop setting `RequiredForOnline=no` in our default network configs. This *also* seems like a reasonable implementation, probably a less fucked up one than mine.
