From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Tue, 27 Apr 2021 12:45:05 +0000
Message-ID: <120341.rc621172382@nixpkgs.nixlore.dev>
In-Reply-To: <120341.patch.be1392dbd9de@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev> <120341.patch.be1392dbd9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#discussion_r621172382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stm32cubemx/default.nix b/pkgs/development/tools/misc/stm32cubemx/default.nix
> @@ -1,47 +1,52 @@
> [...]
> +# TODO: JDK16 causes STM32CubeMX to crash right now, so we fixed the version to JDK11
> +# This may be fixed in a future version of STM32CubeMX. This issue has been reported to ST:
> +# https://community.st.com/s/question/0D53W00000jnOzPSAU/stm32cubemx-crashes-on-launch-with-openjdk16
> +# If you're updating this derivation, check the link above to see if it's been fixed upstream
> +# and try replacing all occurrences of jdk11 with jre and test whether it works.
>  let
> -  version = "6.0.1";
> +  version = "6.2.1";

```suggestion
```
