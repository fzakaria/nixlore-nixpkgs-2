From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Fri, 05 Jun 2020 15:20:15 +0000
Message-ID: <89408.rc435992172@nixpkgs.nixlore.dev>
In-Reply-To: <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r435992172
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  configureFlags = with stdenv.lib; [
> +    ( optionalString enableUrls "--enable-urls" )
> +    ( optionalString disableRegex "--disable-regex" )
> +    #( optionalString enableSignatures "--enable-signatures" )

```suggestion
    ( optionalString enableSignatures "--enable-signatures" )
```
