From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Mon, 11 Oct 2021 23:59:18 +0000
Message-ID: <141242.c940526167@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-940526167
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the proper solution? The prefix given be `--localstatedir` ends up getting used as a prefix in the generated`$out/etc/swtpm-localca.conf`. Preferably, this prefix should be `/var`
