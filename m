From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ec2: pass -F backing image format as it is now necessary
Date: Wed, 24 Aug 2022 18:53:38 +0000
Message-ID: <187855.c1226111078@nixpkgs.nixlore.dev>
In-Reply-To: <187855@nixpkgs.nixlore.dev>
References: <187855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187855#issuecomment-1226111078
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git blame`, ping @nlewo @tfc for `openstack-image.nix` (which seems to fail), @fgaz for `image-contents.nix` (which seems to be stuck too but succeed?), @tfc @rnhmjoj @thefloweringash for `ec2.nix` (which seems to fail due to `amazon-init`) if I'm not wrong.
