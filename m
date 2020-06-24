From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: fix backward multiple outputs conditional
Date: Wed, 24 Jun 2020 22:09:49 +0000
Message-ID: <91277.c649099563@nixpkgs.nixlore.dev>
In-Reply-To: <91277@nixpkgs.nixlore.dev>
References: <91277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91277#issuecomment-649099563
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, my bad, the `setOutputFlags` part disables putting flags like `--bindir=/foo/bar` into `configureFlags`... that wouldn't work in cmake anyway, would it?
