From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: 0.3.6 -> 0.3.11
Date: Thu, 05 Aug 2021 14:22:32 +0000
Message-ID: <122240.rc683501334@nixpkgs.nixlore.dev>
In-Reply-To: <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
References: <122240@nixpkgs.nixlore.dev> <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122240#discussion_r683501334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
> @@ -1,29 +1,54 @@
> [...]
> -    chmod +x goku
> -    chmod +x gokuw
>      mkdir -p $out/bin
> -    cp goku $out/bin
> -    cp gokuw $out/bin
> +    cp karabiner_configurator.core $out/bin/goku
> +    # https://github.com/yqrashawn/GokuRakuJoudo/blob/a9016fe1ffd700365b1929a87a15c90132903640/.github/workflows/build-and-release.yaml#L34-L38
> +    touch $out/bin/gokuw

```suggestion
```
