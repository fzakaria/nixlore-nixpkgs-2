From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Wed, 12 Jan 2022 17:34:54 +0000
Message-ID: <154773.rc783298244@nixpkgs.nixlore.dev>
In-Reply-To: <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r783298244
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rm $out/bin/pijuice_cli
> +    rm $out/bin/pijuice_sys.py
> +    rm $out/bin/pijuiceboot
> +    mv $out/bin/pijuice_cli.py $out/bin/pijuice_cli
> +   '';
> +
> +  meta = with lib; {
> +    description = "PiJuice library";

A more substantial description:

```suggestion
    description = "Library and resources for PiJuice HAT for Raspberry Pi";
```
