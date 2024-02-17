From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Sat, 17 Feb 2024 12:33:14 +0000
Message-ID: <250927.rc1493329632@nixpkgs.nixlore.dev>
In-Reply-To: <250927.rc1493329405@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev> <250927.rc1493329405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#discussion_r1493329632
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix

> Something (gnumake/ninja?) has decided to kill cicc it seems like, so the real error must have happened earlier?

It is most probably OOM Killer, it consumes a lot of RAM when I build it. (Maybe we should make vllm require big-parallel?)
