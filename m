From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Wed, 17 Nov 2021 07:20:20 +0000
Message-ID: <144429.c971300544@nixpkgs.nixlore.dev>
In-Reply-To: <144429@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#issuecomment-971300544
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I relied on this fix while testing changes for https://github.com/NixOS/nixpkgs/pull/144422. I went from non-functional boot loader and back again several times using this PR to verifying the updated systemd + patchset resulted in a working boot-loader.
