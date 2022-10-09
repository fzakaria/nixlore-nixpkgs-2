From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Sun, 09 Oct 2022 13:33:16 +0000
Message-ID: <189075.c1272543994@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#issuecomment-1272543994
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it need some whitelisting?

Indeed it works if I remove https://github.com/NixOS/nixpkgs/blob/79d1df0c0322943098abafaf0e428ebfce8d1170/nixos/modules/system/boot/stage-1.nix#L95, but the comment there gives me the impression that that's _not_ what we're supposed to do. :upside_down_face:

However, I have no idea how it'd be done correctly. @alyssais, can you advise?
