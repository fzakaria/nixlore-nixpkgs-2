From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sun, 08 Oct 2023 18:45:58 +0000
Message-ID: <255185.rc1349759936@nixpkgs.nixlore.dev>
In-Reply-To: <255185@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1349759936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nrf-command-line-tools/default.nix b/pkgs/development/tools/misc/nrf-command-line-tools/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    };
> +    aarch64-linux = {
> +      name = "linux-arm64";
> +      sha256 = "bcad32f9340c60374589e6613aa773dd9255e0cea7c50b9bd83ee47ca170a536";
> +    };
> +    armv7l-linux = {
> +      name = "linux-armhf";
> +      sha256 = "7b217b434e675dba4ae3a6f611fb9e15835bbe106fd1a4a4052ae68954111a2e";

```suggestion
      hash = "1b69272c704f4526b8560fe3c64b92769626261c2a285258bde550d3dd218873";
    };
    aarch64-linux = {
      name = "linux-arm64";
      hash = "bcad32f9340c60374589e6613aa773dd9255e0cea7c50b9bd83ee47ca170a536";
    };
    armv7l-linux = {
      name = "linux-armhf";
      hash = "7b217b434e675dba4ae3a6f611fb9e15835bbe106fd1a4a4052ae68954111a2e";
```
we should also use sri hashes here
