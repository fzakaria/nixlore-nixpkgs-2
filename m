From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin: init at 6.1.0
Date: Sun, 14 Mar 2021 21:13:50 +0000
Message-ID: <116343.rc593961833@nixpkgs.nixlore.dev>
In-Reply-To: <116343.patch.bec3b30b9ede@nixpkgs.nixlore.dev>
References: <116343@nixpkgs.nixlore.dev> <116343.patch.bec3b30b9ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116343#discussion_r593961833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +  pname = "onlyoffice-desktopeditors";
> +  version = "6.1.0";
> +  minor = "90";
> +  src = fetchurl {
> +    url =
> +      "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_${version}-${minor}_amd64.deb";

```suggestion
    url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_${version}-${minor}_amd64.deb";
```
