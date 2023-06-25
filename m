From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrc-get: init at 1.1.1
Date: Sun, 25 Jun 2023 20:18:46 +0000
Message-ID: <234279.rc1241280401@nixpkgs.nixlore.dev>
In-Reply-To: <234279.patch.d76872fefd67@nixpkgs.nixlore.dev>
References: <234279@nixpkgs.nixlore.dev> <234279.patch.d76872fefd67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234279#discussion_r1241280401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vrc-get/default.nix b/pkgs/tools/misc/vrc-get/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  # Make openssl-sys use pkg-config.
> +  OPENSSL_NO_VENDOR = 1;
> +
> +  cargoSha256 = "0szwr8r1y7w82xfx24ffxwqa9gv8m35k30nycfn8vng54vba1rcy";
> +
> +  meta = with lib; {
> +    description = "Open Source command line client of VRChat Package Manager, the main feature of VRChat Creator Companion (VCC), that supports Windows, Linux, and macOS.";

```suggestion
    description = "Command line client of VRChat Package Manager, the main feature of VRChat Creator Companion (VCC)";
```
