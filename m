From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.tp_smapi: fix build for 6.4+
Date: Thu, 20 Jul 2023 19:04:44 +0000
Message-ID: <243933.rc1269857627@nixpkgs.nixlore.dev>
In-Reply-To: <243933.patch.55c8c196015a@nixpkgs.nixlore.dev>
References: <243933@nixpkgs.nixlore.dev> <243933.patch.55c8c196015a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243933#discussion_r1269857627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tp_smapi/default.nix b/pkgs/os-specific/linux/tp_smapi/default.nix
> @@ -1,18 +1,38 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "evgeni";
> +    owner = "linux-thinkpad";
>      repo = "tp_smapi";
>      rev = "tp-smapi/${version}";
>      sha256 = "1rjb0njckczc2mj05cagvj0lkyvmyk6bw7wkiinv81lw8m90g77g";
>      name = "tp-smapi-${version}";

```suggestion
```
