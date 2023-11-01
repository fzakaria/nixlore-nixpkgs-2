From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Wed, 01 Nov 2023 13:01:59 +0000
Message-ID: <247713.rc1378772739@nixpkgs.nixlore.dev>
In-Reply-To: <247713.r1708169197@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.r1708169197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1378772739
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tidgi/default.nix b/pkgs/applications/misc/tidgi/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Customizable personal knowledge-base with git as backup manager and blogging platform.";
> +    homepage = "https://github.com/tiddly-gittly/TidGi-Desktop";
> +    changelog = "https://github.com/tiddly-gittly/TidGi-Desktop/releases/tag/v${version}";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ ];
> +    platforms = [ "aarch64-darwin" "x86_64-darwin" ];

```suggestion
    platforms = [ "aarch64-darwin" "x86_64-darwin" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
