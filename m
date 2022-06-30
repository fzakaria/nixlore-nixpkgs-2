From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nrfconnect: init at 3.11.1
Date: Thu, 30 Jun 2022 13:19:57 +0000
Message-ID: <179643.rc911018661@nixpkgs.nixlore.dev>
In-Reply-To: <179643.patch.7727befa4d59@nixpkgs.nixlore.dev>
References: <179643@nixpkgs.nixlore.dev> <179643.patch.7727befa4d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179643#discussion_r911018661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/nrfconnect/default.nix b/pkgs/tools/bluetooth/nrfconnect/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "nrfconnect";
> +  version = "3.11.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://nsscprodmedia.blob.core.windows.net/prod/software-and-other-downloads/desktop-software/nrf-connect-for-desktop/${lib.versions.major version}-${lib.versions.minor version}-${lib.versions.patch version}/nrfconnect-${version}-x86_64.appimage";
> +    sha256 = "sha256-Q6QAFqTCFEcZBIlH9KaO4oAYiwCExvJ3h1PBtlGbhhA=";
> +    name="${pname}-${version}.AppImage";

```suggestion
    name = "${pname}-${version}.AppImage";
```
