From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 10:01:17 +0000
Message-ID: <116826.rc597546332@nixpkgs.nixlore.dev>
In-Reply-To: <116826.patch.29072962edec@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.patch.29072962edec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r597546332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsidplayfp/default.nix b/pkgs/development/libraries/libsidplayfp/default.nix
> @@ -37,9 +52,15 @@ stdenv.mkDerivation rec {
> [...]
> +      C64 system and the SID chips.
> +    '';
> +    homepage = "https://github.com/libsidplayfp/libsidplayfp";
>      license = with licenses; [ gpl2Plus ];
> -    maintainers = with maintainers; [ ramkromberg ];
> -    platforms = with platforms; unix;
> +    maintainers = with maintainers; [ ramkromberg OPNA2608 ];
> +    platforms = with platforms; unix ++ windows;

```suggestion
    platforms = platforms.all;
```
