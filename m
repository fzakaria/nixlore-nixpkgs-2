From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-disk-image: fix installBootLoader for disabled grub
Date: Wed, 19 Jul 2023 19:40:01 +0000
Message-ID: <244395.r1537904294@nixpkgs.nixlore.dev>
In-Reply-To: <244395@nixpkgs.nixlore.dev>
References: <244395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244395#pullrequestreview-1537904294
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this is a fun issue. The qemu-vm modules masked it by always setting `grub.device`: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix#L983

LGTM
