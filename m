From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg fails to start in newer NixOS (>= 21.05) on a machine with a broken display and an external screen
Date: Mon, 30 Aug 2021 19:49:16 +0000
Message-ID: <136138.c908640141@nixpkgs.nixlore.dev>
In-Reply-To: <136138@nixpkgs.nixlore.dev>
References: <136138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136138#issuecomment-908640141
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. It looks like there is a difference in existence of `/dev/dri/card0`, sounds highly relevant…

Could you check that it indeed does not exist on the installed system, and maybe post the two `dmesg` listings for comparison? Sounds like `i915` is not loaded on the installed system or something like that.
