From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Thu, 15 Dec 2022 19:12:17 +0000
Message-ID: <206286.rc1050041709@nixpkgs.nixlore.dev>
In-Reply-To: <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1050041709
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -1,82 +1,39 @@
> [...]
>    '';
> 
> -})
> +  meta = {
> +    description = "XenServer guest utilities";
> +    homepage = "https://github.com/xenserver/xe-guest-utilities";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ benwbooth ];

Might as well drop the maintainer. They added the package in 2016 and then nothing. Last commit also in 2016.

```
449d908b885 xe-guest-utilities: init at 6.2.0
b861bf8ddff Remove double-backslashes from grub conf file
