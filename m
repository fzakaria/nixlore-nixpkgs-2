From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_cspnonce: init at 1.3
Date: Sun, 21 Mar 2021 03:07:32 +0000
Message-ID: <93527.rc598212566@nixpkgs.nixlore.dev>
In-Reply-To: <93527.patch.25edd522e69f@nixpkgs.nixlore.dev>
References: <93527@nixpkgs.nixlore.dev> <93527.patch.25edd522e69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93527#discussion_r598212566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_cspnonce/default.nix b/pkgs/servers/http/apache-modules/mod_cspnonce/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cp .libs/mod_cspnonce.so $out/modules
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "An Apache2 module that makes it dead simple to add nonce values to the CSP";
> +
> +    homepage = "https://github.com/wyattoday/mod_cspnonce";

```suggestion
    description = "An Apache2 module that makes it dead simple to add nonce values to the CSP";
    homepage = "https://github.com/wyattoday/mod_cspnonce";
```
