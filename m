From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: fix python plugin usage
Date: Fri, 27 Nov 2020 09:02:55 +0000
Message-ID: <100642.rc531465878@nixpkgs.nixlore.dev>
In-Reply-To: <100642.patch.1eae217a5ff2@nixpkgs.nixlore.dev>
References: <100642@nixpkgs.nixlore.dev> <100642.patch.1eae217a5ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100642#discussion_r531465878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
> @@ -20,22 +20,31 @@ stdenv.mkDerivation rec {
>      sha256 = "11cxbva9ni98gii59xmbxh4c6idcg3mg0pgdsp1c3j0yg7ix0lj3";
>    };
>  
> -  nativeBuildInputs = [ cmake ronn pkgconfig wrapGAppsHook ];
> +  nativeBuildInputs = [
> +    cmake ronn pkgconfig wrapGAppsHook gobject-introspection

```suggestion
    cmake ronn pkg-config wrapGAppsHook gobject-introspection
```
