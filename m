From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable EFI initrd loader
Date: Sat, 16 Oct 2021 01:38:30 +0000
Message-ID: <140587.c944835069@nixpkgs.nixlore.dev>
In-Reply-To: <140587@nixpkgs.nixlore.dev>
References: <140587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140587#issuecomment-944835069
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I +1'd this pull request a while ago, but to be more explicit about my support for this PR: this is absolutely **required** for NixOS to boot on ARMv8 UEFI platforms with kernels >= 5.12 in its default configuration (systemd-boot). Currently the default configuration leads to an unbootable system.

I've been using a variant of this PR for months on my system and can confirm it works and has no noticeable harmful effect: https://github.com/delroth/infra.delroth.net/commit/2f67f445f7b2f29a2a46757dc24b1181c936acce

Can someone please merge this PR? @samueldr
