From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colloid: init at 2022-05-15
Date: Mon, 28 Aug 2023 04:41:37 +0000
Message-ID: <173069.rc1306899636@nixpkgs.nixlore.dev>
In-Reply-To: <173069.patch.492df93ca74f@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev> <173069.patch.492df93ca74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069#discussion_r1306899636
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colloid/default.nix b/pkgs/data/themes/colloid/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  assert lib.assertMsg (unknownTweaks == [ ]) ''
> +    You entered wrong tweaks: ${toString unknownTweaks}
> +    Valid tweaks are: ${toString validTweaks}
> +  '';
> +
> +  stdenvNoCC.mkDerivation rec {
> +    pname = "Colloid-gtk-theme";
> +    version = "2022-05-15";

```suggestion
    version = "2023-08-12";
```
