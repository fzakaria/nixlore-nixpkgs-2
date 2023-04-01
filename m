From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Sat, 01 Apr 2023 08:37:57 +0000
Message-ID: <212799.c1492879362@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1492879362
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Installing both ipu6-drivers and ivsc-drivers in parallel leads to a collision.
> 
> ```
> error: builder for '/nix/store/gf2i6gxalmb4phphla1cx8620w4n3ljx-kernel-modules.drv' failed with exit code 25;
>        last 1 log lines:
>        > error: collision between `/nix/store/7srcn7k9kh5w4fkbark6b9ppky95jcjc-ivsc-drivers-unstable-2023-01-06/lib/modules/6.2.6/updates/mei-vsc.ko.xz' and `/nix/store/8mdgyiixan3c61cb7cngsc1cpzx7rn6s-ipu6-drivers-unstable-2023-01-17/lib/modules/6.2.6/updates/mei-vsc.ko.xz'
>        For full logs, run 'nix log /nix/store/gf2i6gxalmb4phphla1cx8620w4n3ljx-kernel-modules.drv'.
> ```

Should we open an issue with this? I might be misunderstanding something, but aren't both packages needed to make the webcam work?
