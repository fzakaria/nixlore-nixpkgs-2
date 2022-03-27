From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bin-paste: init at 2.0.0
Date: Sun, 27 Mar 2022 13:00:33 +0000
Message-ID: <165488.rc835904204@nixpkgs.nixlore.dev>
In-Reply-To: <165488.r922448940@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev> <165488.r922448940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488#discussion_r835904204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bin/default.nix b/pkgs/servers/bin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  LIBCLANG_PATH="${llvmPackages.libclang}/lib";
> +
> +  buildInputs = [ ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  meta = with lib; {
> +    description = "a paste bin.";

```suggestion
    description = "Paste bin";
```
