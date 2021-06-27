From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.0.11-14 -> 7.1.0-0
Date: Sun, 27 Jun 2021 07:36:13 +0000
Message-ID: <126768.c869116834@nixpkgs.nixlore.dev>
In-Reply-To: <126768@nixpkgs.nixlore.dev>
References: <126768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126768#issuecomment-869116834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aren't the imagemagick backports being a bit too fast?  Upstream bugs [happen](https://github.com/ImageMagick/ImageMagick6/issues/159), so I'd at least expect to wait until the updates get into the `nixos-unstable` channel without causing much regression (unless they include a significant security fix).
