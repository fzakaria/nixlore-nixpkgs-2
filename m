From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uamqp: use openssl on darwin-aarch64
Date: Wed, 26 Apr 2023 10:55:46 +0000
Message-ID: <175161.c1523220697@nixpkgs.nixlore.dev>
In-Reply-To: <175161@nixpkgs.nixlore.dev>
References: <175161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175161#issuecomment-1523220697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the part which now started to fail with `-Werror,-Wdeprecated-declarations` (on aarch64-darwin _only_; not sure what exactly triggered the change)
https://hydra.nixos.org/build/217151025#tabs-buildsteps

/cc PR #226795
