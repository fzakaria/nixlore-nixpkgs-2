From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] archi: init at 4.7.1
Date: Mon, 30 Nov 2020 23:43:56 +0000
Message-ID: <103355.rc532976636@nixpkgs.nixlore.dev>
In-Reply-To: <103355.patch.e50353238c46@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev> <103355.patch.e50353238c46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355#discussion_r532976636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    description = "ArchiMate modelling toolkit";
> +    longDescription = ''
> +      Archi is an open source modelling toolkit to create ArchiMate
> +      models and sketches.
> +    '';
> +    homepage = "https://www.archimatetool.com/";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```
