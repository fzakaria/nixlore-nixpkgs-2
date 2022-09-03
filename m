From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: 5.4.2753.37 -> 5.4.2753.47
Date: Sat, 03 Sep 2022 19:04:42 +0000
Message-ID: <188192.rc962192207@nixpkgs.nixlore.dev>
In-Reply-To: <188192.patch.a04201bb98ab@nixpkgs.nixlore.dev>
References: <188192@nixpkgs.nixlore.dev> <188192.patch.a04201bb98ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188192#discussion_r962192207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -20,11 +20,11 @@ let
>    vivaldiName = if isSnapshot then "vivaldi-snapshot" else "vivaldi";
>  in stdenv.mkDerivation rec {
>    pname = "vivaldi";
> -  version = "5.4.2753.37-1";
> +  version = "5.4.2753.47-1";

```suggestion
  version = "5.4.2753.47";
```
Isn't this just the deb version number that is unused by upstream?
