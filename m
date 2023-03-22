From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Wed, 22 Mar 2023 07:30:33 +0000
Message-ID: <95901.c1479036924@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-1479036924
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GRUB BLS module (blscfg.mod) does not support ZFS.  Source [1](https://github.com/openzfs/openzfs-docs/blob/33b846f3e6f56e9b66e4ff5e40c8ca61c2aff790/docs/Getting%20Started/Fedora/Root%20on%20ZFS/5-bootloader.rst) (search in page for blscfg); therefore we must disable BLS if ZFS support is enabled.
