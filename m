From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: fix wrong localstatedir
Date: Tue, 23 Feb 2021 15:41:59 +0000
Message-ID: <114017.c784293888@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017#issuecomment-784293888
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test passes now though there is

`machine # [    4.111376] systemd[1]: /nix/store/85z84afn6d2fkmr4swimvl3fnzhmq0r8-unit-qemu-guest-agent.socket/qemu-guest-agent.socket:6:` `ListenStream= references a path below legacy directory /var/run/, updating /var/run/qga.sock → /run/qga.sock; please update the unit file accordingly.`
