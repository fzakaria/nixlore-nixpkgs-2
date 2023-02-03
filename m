From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: Make virtualbox OVA generation more generic
Date: Fri, 03 Feb 2023 18:42:54 +0000
Message-ID: <196840.rc1096145410@nixpkgs.nixlore.dev>
In-Reply-To: <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
References: <196840@nixpkgs.nixlore.dev> <196840.patch.b9dab4855bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196840#discussion_r1096145410
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -124,6 +124,29 @@ in {
> [...]
> +          bootable = "on";
> +          hostiocache = "on";
> +        };
> +        description = lib.mdDoc ''
> +          Parameters passed to the VirtualBox appliance. Must have at least
> +          `name`.
> +
> +          Run <literal>VBoxManage storagectl --help</literal> to see more options.

Replace those `literal` tags with single backquote, like on the line above.
