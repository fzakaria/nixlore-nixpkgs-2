From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: 0.3.6 -> 0.3.11
Date: Thu, 05 Aug 2021 14:22:17 +0000
Message-ID: <122240.rc683501086@nixpkgs.nixlore.dev>
In-Reply-To: <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
References: <122240@nixpkgs.nixlore.dev> <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122240#discussion_r683501086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
> @@ -1,29 +1,54 @@
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "Karabiner configurator";
>      homepage = "https://github.com/yqrashawn/GokuRakuJoudo";
>      license = licenses.gpl3;
> -    maintainers = [ maintainers.nikitavoloboev ];
> +    maintainers = [ maintainers.nikitavoloboev maintainers.hlolli ];

```suggestion
    maintainers = with maintainers; [ nikitavoloboev hlolli ];
```
