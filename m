From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r20.03] sigil: 0.9.14 -> 0.9.16, addressing CVE-2019-14452
Date: Fri, 21 Aug 2020 11:17:26 +0000
Message-ID: <95583.c678239545@nixpkgs.nixlore.dev>
In-Reply-To: <95583@nixpkgs.nixlore.dev>
References: <95583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95583#issuecomment-678239545
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/w8fp0kmqnqfb4gh8lji6gfrj4am47rh9-sigil-0.9.16

#95583 crashes.

> /nix/store/xlsl4iqgcphvxq9s4gm4p0zzzl4h7jzc-sigil-0.9.14

#95873 crashes.

> nix-build --check -A sigil
> /nix/store/yifkzcg07kfvasmc1ycc53nav5s3n4kh-sigil-0.9.14

release-20.03 crashes as well.


```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.09.git.b78e08e981a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236721.840c782d507, nixos-unstable-20.09pre236721.840c782d507"`
 - channels(hexa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
