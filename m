From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Thu, 12 Aug 2021 03:08:59 +0000
Message-ID: <130652.rc687333366@nixpkgs.nixlore.dev>
In-Reply-To: <130652.rc683794503@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev> <130652.rc683794503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#discussion_r687333366
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/1password-gui.nix b/nixos/modules/programs/1password-gui.nix
> @@ -0,0 +1,61 @@
> [...]
> +        _1password-browser-support = {
> +          # source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport";
> +          source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport-Real";
> +          owner = "root";
> +          group = "onepassword";
> +          # permissions = "u+rxs,g+rxs,o+rx";
> +          # capabilities = "cap_setpcap+ep";
> +          setuid = true;

But running 1Password as root in general seems like no solution?! :D
Do you have a suggestion or is waiting for a patched release the only option?
