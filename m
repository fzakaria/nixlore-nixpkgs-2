From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add keyScript option
Date: Sat, 21 Oct 2023 23:39:37 +0000
Message-ID: <251715.c1773946371@nixpkgs.nixlore.dev>
In-Reply-To: <251715@nixpkgs.nixlore.dev>
References: <251715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251715#issuecomment-1773946371
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JulienMalka Given the existence of your Clevis & Tang PR, can I entrust you to drive this PR now? I think the ZFS stuff is still very cool for TPM2 usecases (or Clevis), I would maybe rather introduce TPM2 usecases directly too to support TPM2 based unlock of ZFS rootfs which is impossible with systemd-cryptenroll at the moment because it only supports cryptsetup.
