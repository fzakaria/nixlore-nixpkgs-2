From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 17:26:46 +0000
Message-ID: <257525.rc1370573400@nixpkgs.nixlore.dev>
In-Reply-To: <257525.r1695456284@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.r1695456284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1370573400
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clevis.nix b/nixos/tests/clevis.nix
> @@ -0,0 +1,440 @@
> [...]
> +
> +        default_flags = {**hd_flags, **qemu_flags}
> +
> +        def create_machine_named(name):
> +            return create_machine({**default_flags, "name": name})
> +      '';
> +
> +      tpmEmulator = ''

Does #229035 help with this?
