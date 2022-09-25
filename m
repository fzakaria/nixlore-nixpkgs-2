From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: util-linux: write utility is broken (no setgid enabled, bad group ownership)
Date: Sun, 25 Sep 2022 05:23:49 +0000
Message-ID: <192777.c1257123460@nixpkgs.nixlore.dev>
In-Reply-To: <192777@nixpkgs.nixlore.dev>
References: <192777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192777#issuecomment-1257123460
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/**` is not allowed setgid (or setuid).  On NixOS that's worked around by options that create wrappers into `/run/wrappers/bin/`
