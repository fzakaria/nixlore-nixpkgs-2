From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8814au: switch to actively-maintained aircrack driver
Date: Wed, 11 Aug 2021 08:51:06 +0000
Message-ID: <133447.rc686631943@nixpkgs.nixlore.dev>
In-Reply-To: <133447.patch.20a008df186b@nixpkgs.nixlore.dev>
References: <133447@nixpkgs.nixlore.dev> <133447.patch.20a008df186b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133447#discussion_r686631943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8814au/default.nix b/pkgs/os-specific/linux/rtl8814au/default.nix
> @@ -31,8 +31,9 @@ stdenv.mkDerivation {
>  
>    meta = with lib; {
>      description = "Realtek 8814AU USB WiFi driver";
> -    homepage = "https://github.com/morrownr/8814au";
> +    homepage = "https://github.com/aircrack-ng/rtl8814au";
>      license = licenses.gpl2Only;
> -    maintainers = [ maintainers.lassulus ];
> +    maintainers = [ maintainers.lassulus maintainers.chaduffy ];

```suggestion
    maintainers = with maintainers; [ lassulus chaduffy ];
```
