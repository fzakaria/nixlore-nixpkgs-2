From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.7 -> 3.0.5
Date: Mon, 08 Mar 2021 18:07:49 +0000
Message-ID: <115419.rc589637508@nixpkgs.nixlore.dev>
In-Reply-To: <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev> <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419#discussion_r589637508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/default.nix b/pkgs/development/interpreters/guile/default.nix
> @@ -76,43 +89,43 @@
> [...]
> +    setupHook = ./setup-hook-2.2.sh;
> +
> +    meta = {
> +      description = "Embeddable Scheme implementation";
> +      homepage = "https://www.gnu.org/software/guile/";
> +      license = lib.licenses.lgpl3Plus;
> +      maintainers = with lib.maintainers; [ ludo lovek323 vrthra ];
> +      platforms = lib.platforms.all;

```suggestion
    meta = with lib; {
      description = "Embeddable Scheme implementation";
      homepage = "https://www.gnu.org/software/guile/";
      license = licenses.lgpl3Plus;
      maintainers = with maintainers; [ ludo lovek323 vrthra ];
      platforms = platforms.all;
```
