From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/networkmanager:_make_basePackages_configu?= =?utf-8?q?rable,_rename_packages=E2=80=A6?=
Date: Wed, 06 Oct 2021 00:18:05 +0000
Message-ID: <140666.rc722796216@nixpkgs.nixlore.dev>
In-Reply-To: <140666.patch.d2aa25921438@nixpkgs.nixlore.dev>
References: <140666@nixpkgs.nixlore.dev> <140666.patch.d2aa25921438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140666#discussion_r722796216
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -227,13 +215,30 @@ in {
> [...]
> +          networkmanager-l2tp
> +          networkmanager-openconnect
> +          networkmanager-openvpn
> +          networkmanager-vpnc
> +          networkmanager-sstp
> +        ];
> +        description = ''
> +          Basic packages of networkmanager, can be set to have a more minimal networkmanager.

```suggestion
          Extra packages to NetworkManager, can be changed to reduce NM's footprint.
```
