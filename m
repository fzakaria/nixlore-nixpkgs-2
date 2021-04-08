From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] materialize: init at 0.7.1
Date: Thu, 08 Apr 2021 20:24:48 +0000
Message-ID: <118685.rc610072886@nixpkgs.nixlore.dev>
In-Reply-To: <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
References: <118685@nixpkgs.nixlore.dev> <118685.patch.f8c1312e955a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118685#discussion_r610072886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    # Provides the mig command used by the krb5-src build script
> +    ++ lib.optional stdenv.isDarwin buildPackages.darwin.bootstrap_cmds;
> +
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      libiconv
> +      darwin.apple_sdk.frameworks.Foundation
> +      darwin.apple_sdk.frameworks.DiskArbitration

```suggestion
      DiskArbitration
      Foundation
```
