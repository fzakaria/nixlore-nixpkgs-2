From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: fix conditional, undefined variable
Date: Fri, 03 Dec 2021 15:57:32 +0000
Message-ID: <132688.rc762055276@nixpkgs.nixlore.dev>
In-Reply-To: <132688.patch.b4863190f277@nixpkgs.nixlore.dev>
References: <132688@nixpkgs.nixlore.dev> <132688.patch.b4863190f277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132688#discussion_r762055276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -162,7 +162,8 @@ def remove_old_entries(gens: List[Tuple[Optional[str], int]]) -> None:
>              else:
>                  prof = "system"

Should we than not just set this to None?
```suggestion
                prof = None
```
