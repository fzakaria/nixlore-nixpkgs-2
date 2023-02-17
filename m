From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperview: init at unstable-2020-09-22
Date: Fri, 17 Feb 2023 19:17:58 +0000
Message-ID: <209624.rc1110243898@nixpkgs.nixlore.dev>
In-Reply-To: <209624.patch.0614908d6268@nixpkgs.nixlore.dev>
References: <209624@nixpkgs.nixlore.dev> <209624.patch.0614908d6268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209624#discussion_r1110243898
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/paperview/default.nix b/pkgs/tools/X11/paperview/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A high performance X11 animated wallpaper setter";
> +    homepage = "https://github.com/glouw/paperview";
> +    meta.platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
```
