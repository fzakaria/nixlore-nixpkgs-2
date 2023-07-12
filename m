From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Wed, 12 Jul 2023 02:07:56 +0000
Message-ID: <242952.rc1260475677@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.7845969b448d@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.7845969b448d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1260475677
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lunarcalendar/default.nix b/pkgs/development/python-modules/lunarcalendar/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "lunarcalendar" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/wolfhong/LunarCalendar";
> +    description = "A Lunar-Solar Converter, containing a number of lunar and solar festivals in China.";

```suggestion
    description = "A Lunar-Solar Converter, containing a number of lunar and solar festivals in China";
```
Please remove the trailing period.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
