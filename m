From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Zoned Storage libraries + helper executables
Date: Sun, 04 Sep 2022 12:56:15 +0000
Message-ID: <189672.rc962309658@nixpkgs.nixlore.dev>
In-Reply-To: <189672.patch.9136910f1e95@nixpkgs.nixlore.dev>
References: <189672@nixpkgs.nixlore.dev> <189672.patch.9136910f1e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189672#discussion_r962309658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libzbc/default.nix b/pkgs/os-specific/linux/libzbc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  configureFlags = lib.optional guiSupport "--enable-gui";
> +
> +  meta = {
> +    description = "ZBC device manipulation library";
> +    homepage = "https://github.com/westerndigitalcorporation/libzbc";
> +    maintainers = with lib.maintainers; [zseri];
> +    license = with lib.licenses; [bsd2 lgpl3Plus];

```suggestion
    maintainers = with lib.maintainers; [ zseri ];
    license = with lib.licenses; [ bsd2 lgpl3Plus ];
```
