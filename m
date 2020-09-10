From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dmidecode: added recommended patches
Date: Thu, 10 Sep 2020 04:06:06 +0000
Message-ID: <97614.rc486050097@nixpkgs.nixlore.dev>
In-Reply-To: <97614.patch.d284d3203a1a@nixpkgs.nixlore.dev>
References: <97614@nixpkgs.nixlore.dev> <97614.patch.d284d3203a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97614#discussion_r486050097
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dmidecode/default.nix b/pkgs/os-specific/linux/dmidecode/default.nix
> @@ -8,6 +8,49 @@ stdenv.mkDerivation rec {
>      sha256 = "1pcfhcgs2ifdjwp7amnsr3lq95pgxpr150bjhdinvl505px0cw07";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # suggested patches for 3.2 according to https://www.nongnu.org/dmidecode/
    (fetchpatch {
```
