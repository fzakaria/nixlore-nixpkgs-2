From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite.skia: cleanup, switch to pname + version, add meta
Date: Sat, 24 Jul 2021 18:12:01 +0000
Message-ID: <131250.rc676028729@nixpkgs.nixlore.dev>
In-Reply-To: <131250.patch.a9d2bdbae352@nixpkgs.nixlore.dev>
References: <131250@nixpkgs.nixlore.dev> <131250.patch.a9d2bdbae352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131250#discussion_r676028729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/aseprite/skia.nix b/pkgs/applications/editors/aseprite/skia.nix
> @@ -73,4 +74,12 @@ stdenv.mkDerivation {
> [...]
>    '';
> +
> +  meta = with lib; {
> +    description = "Skia is a complete 2D graphic library for drawing Text, Geometries, and Images";
> +    homepage = "https://skia.org/";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.all;
    # make fails with missing rule how to make a target
    broken = true;
```
