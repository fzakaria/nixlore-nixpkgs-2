From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use cfg.host.pkgs
Date: Fri, 23 Jun 2023 20:42:24 +0000
Message-ID: <238596.r1495984461@nixpkgs.nixlore.dev>
In-Reply-To: <238596@nixpkgs.nixlore.dev>
References: <238596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238596#pullrequestreview-1495984461
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was not able to run the created machine because it prints this error but creation works again which is what this PR's purpose is.

qemu-system-aarch64: -netdev user,id=user.0,hostfwd=tcp::22-:22,: Could not set up host forwarding rule 'tcp::22-:22'

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
