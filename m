From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Zoned Storage libraries + helper executables
Date: Sun, 04 Sep 2022 12:56:25 +0000
Message-ID: <189672.rc962309702@nixpkgs.nixlore.dev>
In-Reply-To: <189672.patch.8a773bd46aa6@nixpkgs.nixlore.dev>
References: <189672@nixpkgs.nixlore.dev> <189672.patch.8a773bd46aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189672#discussion_r962309702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libzbd/default.nix b/pkgs/os-specific/linux/libzbd/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  configureFlags = lib.optional guiSupport "--enable-gui";
> +
> +  meta = {
> +    description = "Zoned block device manipulation library and tools";
> +    homepage = "https://github.com/westerndigitalcorporation/libzbd";
> +    maintainers = with lib.maintainers; [zseri];
> +    license = with lib.licenses; [lgpl3Plus gpl3Plus];

```suggestion
    maintainers = with lib.maintainers; [ zseri ];
    license = with lib.licenses; [ lgpl3Plus gpl3Plus ];
```
