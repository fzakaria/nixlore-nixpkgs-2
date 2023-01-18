From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wslu: 4.1.0 -> 4.1.1
Date: Wed, 18 Jan 2023 14:54:20 +0000
Message-ID: <211396.rc1073642289@nixpkgs.nixlore.dev>
In-Reply-To: <211396.patch.d128a777ee0a@nixpkgs.nixlore.dev>
References: <211396@nixpkgs.nixlore.dev> <211396.patch.d128a777ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211396#discussion_r1073642289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/wslu/default.nix b/pkgs/tools/system/wslu/default.nix
> @@ -5,19 +5,22 @@
> [...]
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="
> +  ];
>  
>    meta = with lib; {
> -    description = "A collection of utilities for Windows 10 Linux Subsystems";
> +    description = "A collection of utilities for Windows Subsystems for Linux";

```suggestion
    description = "A collection of utilities for Windows Subsystem for Linux";
```
