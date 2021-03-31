From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Wed, 31 Mar 2021 23:48:27 +0000
Message-ID: <118185.rc605290317@nixpkgs.nixlore.dev>
In-Reply-To: <118185.patch.caf6e184f978@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev> <118185.patch.caf6e184f978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#discussion_r605290317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/num-utils/default.nix b/pkgs/tools/text/num-utils/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    description = "programs for dealing with numbers from the command line";
> +    homepage = "http://suso.suso.org/xulu/Num-utils";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;
> +    executables = [
> +      "average" "bound" "interval" "normalize"
> +      "numgrep" "numprocess" "numsum" "random" "range" "round" ];
> +  };

I don't think we normally set this.

```suggestion
```
