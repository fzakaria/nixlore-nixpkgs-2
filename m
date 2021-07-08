From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inklecate: init at 1.0.0
Date: Thu, 08 Jul 2021 09:37:56 +0000
Message-ID: <129591.rc666034382@nixpkgs.nixlore.dev>
In-Reply-To: <129591.patch.23a95af60f6b@nixpkgs.nixlore.dev>
References: <129591@nixpkgs.nixlore.dev> <129591.patch.23a95af60f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129591#discussion_r666034382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    longDescription = ''
> +      Inklecate is a command-line compiler for ink, inkle's open source
> +      scripting language for writing interactive narrative
> +      '';
> +    homepage        = "https://www.inklestudios.com/ink/";
> +    downloadPage    = "${repo}/releases";
> +    license         = lib.licenses.mit;
> +    platforms       = platforms.linux ++ platforms.darwin;

```suggestion
    license         = licenses.mit;
    platforms       = platforms.unix;
```
