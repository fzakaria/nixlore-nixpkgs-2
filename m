From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php fileinfo extension: avoid tests on aarch64-linux
Date: Wed, 15 Dec 2021 08:33:56 +0000
Message-ID: <150805.c994493443@nixpkgs.nixlore.dev>
In-Reply-To: <150805@nixpkgs.nixlore.dev>
References: <150805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150805#issuecomment-994493443
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is 100% reproducible/unavoidable on Hydra retries but not on (some) other places, e.g. on `aarch64.nixos.community` it succeeds for me.
