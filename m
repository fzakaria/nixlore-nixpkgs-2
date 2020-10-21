From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix qemu_test being used in normal VMs
Date: Wed, 21 Oct 2020 14:21:30 +0000
Message-ID: <101246.c713613292@nixpkgs.nixlore.dev>
In-Reply-To: <101246@nixpkgs.nixlore.dev>
References: <101246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101246#issuecomment-713613292
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [ ]  Test I have not broken more things by removing `config.system.build.qemu`
There is one case of `system.build.qemu` in `nixos/lib/build-vms.nix`.
