From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: patch to fix missing icon bug
Date: Thu, 02 Jun 2022 20:18:14 +0000
Message-ID: <175980.rc888379058@nixpkgs.nixlore.dev>
In-Reply-To: <175980.patch.d76b9bc1b65f@nixpkgs.nixlore.dev>
References: <175980@nixpkgs.nixlore.dev> <175980.patch.d76b9bc1b65f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175980#discussion_r888379058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
> @@ -20,6 +20,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-6xQniOLNUk8tDkooDN3Tp6sb43GqoynO6+fN9yhNqZ4=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "symbolic-icons.patch";
> +      url =
> +        "https://github.com/astroidmail/astroid/commit/7c2022f06a4146ad62e858bcaacdb4ee817851b9.patch";

```suggestion
      url = "https://github.com/astroidmail/astroid/commit/7c2022f06a4146ad62e858bcaacdb4ee817851b9.patch";
```
