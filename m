From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: fix build when sandboxing is disabled on x86_64-darwin
Date: Tue, 15 Nov 2022 13:31:13 +0000
Message-ID: <201095.c1315315075@nixpkgs.nixlore.dev>
In-Reply-To: <201095@nixpkgs.nixlore.dev>
References: <201095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201095#issuecomment-1315315075
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix store gc` to make sure no builds were still present, disabled the sandbox, then ran `nixpkgs-review`.

 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

Result of `nixpkgs-review pr 201095` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- edk2-uefi-shell
