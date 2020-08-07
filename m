From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm: add option package
Date: Fri, 07 Aug 2020 05:15:59 +0000
Message-ID: <94185.r463039056@nixpkgs.nixlore.dev>
In-Reply-To: <94185@nixpkgs.nixlore.dev>
References: <94185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94185#pullrequestreview-463039056
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pushing me to this review.
I never thought that this is needed. A dwm package is always personalized since no configuration file can be passed to dwm during runtime. This setting allows a systems administrator to make its configuration to the systems default. As alternative the systems adminstrator could override the dwm in its overlay.
I am neutral to this change, since it do not change the user environment override behaviour, an users installed dwm with nix-env will win.
