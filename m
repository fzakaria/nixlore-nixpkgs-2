From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.PyChromecast: 6.0.0 -> 7.1.0
Date: Wed, 26 Aug 2020 23:22:20 +0000
Message-ID: <92502.c681173453@nixpkgs.nixlore.dev>
In-Reply-To: <92502@nixpkgs.nixlore.dev>
References: <92502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92502#issuecomment-681173453
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this change broke pkgs.catt at runtime, due to this https://github.com/skorokithakis/catt/issues/271
