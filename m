From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Sun, 06 Jun 2021 18:35:07 +0000
Message-ID: <125545.c855442354@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-855442354
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing (probably) the same issue with neochat, which segfaults at start.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.650.eaba7870ffc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"home-manager-21.05, nixos-21.05.650.eaba7870ffc, nixos-unstable-21.11pre293089.1c2986bbb80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
[ 2149.964746] QQmlThread[15463]: segfault at 0 ip 00007f299f9971d0 sp 00007f29877fc918 error 4 in libQt5Qml.so.5.15.2[7f299f791000+2f3000]
[ 2149.964752] Code: 89 6b 10 e9 27 ff ff ff 66 90 48 c7 43 10 00 00 00 00 e9 18 ff ff ff e8 de a9 df ff 66 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 <48> 8b 06 48 89 07 48 85 c0 74 05 f0 83 40 08 01 c3 90 66 66 2e 0f
```
