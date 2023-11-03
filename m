From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pkg/swiftlint
Date: Fri, 03 Nov 2023 13:12:40 +0000
Message-ID: <250032.rc1381662389@nixpkgs.nixlore.dev>
In-Reply-To: <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
References: <250032@nixpkgs.nixlore.dev> <250032.patch.c280d51d4333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250032#discussion_r1381662389
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftlint/default.nix b/pkgs/development/tools/swiftlint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A tool to enforce Swift style and conventions";
> +    homepage = "https://github.com/realm/SwiftLint";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rhousand ];
> +    platforms = platforms.darwin;
> +    hydraPlatforms = [];

```suggestion
    hydraPlatforms = [];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
