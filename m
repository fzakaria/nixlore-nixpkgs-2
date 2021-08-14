From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skrooge: 2.24.6 ->2.26.1
Date: Sat, 14 Aug 2021 23:51:59 +0000
Message-ID: <134048.rc689005855@nixpkgs.nixlore.dev>
In-Reply-To: <134048.patch.b3fcace83f36@nixpkgs.nixlore.dev>
References: <134048@nixpkgs.nixlore.dev> <134048.patch.b3fcace83f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134048#discussion_r689005855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/skrooge/default.nix b/pkgs/applications/office/skrooge/default.nix
> @@ -7,11 +7,11 @@
>  
>  mkDerivation rec {
>    pname = "skrooge";
> -  version = "2.24.6";
> +  version = "2.26.1";
>  
>    src = fetchurl {
>      url = "http://download.kde.org/stable/skrooge/${pname}-${version}.tar.xz";

```suggestion
    url = "https://download.kde.org/stable/skrooge/${pname}-${version}.tar.xz";
```
