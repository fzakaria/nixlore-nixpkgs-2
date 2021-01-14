From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rizin: init at unstable-2021-01-13
Date: Thu, 14 Jan 2021 06:46:40 +0000
Message-ID: <109305.rc557074674@nixpkgs.nixlore.dev>
In-Reply-To: <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
References: <109305@nixpkgs.nixlore.dev> <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109305#discussion_r557074674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = {
> +    description = "unix-like reverse engineering framework and commandline tools";
> +    homepage = "https://rizin.re/";
> +    license = stdenv.lib.licenses.lgpl3Only;
> +    maintainers = with stdenv.lib.maintainers; [ pamplemousse ];
> +    platforms = with stdenv.lib.platforms; linux;
> +  };

```suggestion
  meta = with lib; {
    description = "unix-like reverse engineering framework and commandline tools";
    homepage = "https://rizin.re/";
    license = licenses.lgpl3Only;
    maintainers = with maintainers; [ pamplemousse ];
    platforms = with platforms; linux;
  };
```
