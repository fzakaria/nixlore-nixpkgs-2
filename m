From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-webkit-debug-proxy: init at 1.9.0
Date: Thu, 25 May 2023 20:26:04 +0000
Message-ID: <232212.rc1205972536@nixpkgs.nixlore.dev>
In-Reply-To: <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
References: <232212@nixpkgs.nixlore.dev> <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232212#discussion_r1205972536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix b/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildInputs = [ libimobiledevice libusb1 libplist openssl ];
> +
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description =
> +      "A DevTools proxy (Chrome Remote Debugging Protocol) for iOS devices (Safari Remote Web Inspector).";

```suggestion
    description = "A DevTools proxy (Chrome Remote Debugging Protocol) for iOS devices (Safari Remote Web Inspector).";
```
