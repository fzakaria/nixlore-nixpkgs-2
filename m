From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] xorg.xorgcffiles: 1.0.6 -> 1.0.7 broke transfig
Date: Mon, 23 Aug 2021 08:18:36 +0000
Message-ID: <135337.c903547368@nixpkgs.nixlore.dev>
In-Reply-To: <135337@nixpkgs.nixlore.dev>
References: <135337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135337#issuecomment-903547368
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens because https://github.com/NixOS/nixpkgs/blob/fef0331b1add4741ee60ada0dcfed9990cde157c/pkgs/servers/x11/xorg/imake.patch removes `#define LinuxRedHat     8` and breaks all future enum comparisons. I'll try to amend it.
