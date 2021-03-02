From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: add required libraries to library path
Date: Tue, 02 Mar 2021 16:21:40 +0000
Message-ID: <114820.rc585709545@nixpkgs.nixlore.dev>
In-Reply-To: <114820.patch.091bd4d62250@nixpkgs.nixlore.dev>
References: <114820@nixpkgs.nixlore.dev> <114820.patch.091bd4d62250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114820#discussion_r585709545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
> @@ -1,20 +1,50 @@
> [...]
> -stdenv.mkDerivation rec {
> +in stdenv.mkDerivation rec {
>    version = "3.0.2";
>    pname = "hyper";
>    src = fetchurl {
> -    url = "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}_amd64.deb";
> +    url =
> +      "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}_amd64.deb";

```suggestion
    url = "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}_amd64.deb";
```
