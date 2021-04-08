From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxitreader: init at 2.4.4.0911
Date: Thu, 08 Apr 2021 00:07:50 +0000
Message-ID: <118769.rc609151428@nixpkgs.nixlore.dev>
In-Reply-To: <118769.patch.73d596e3f7cd@nixpkgs.nixlore.dev>
References: <118769@nixpkgs.nixlore.dev> <118769.patch.73d596e3f7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118769#discussion_r609151428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/foxitreader/default.nix b/pkgs/applications/misc/foxitreader/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +mkDerivation rec {
> +  pname = "foxitreader";
> +
> +  version = "2.4.4.0911";
> +  src = fetchzip {
> +    url = "https://cdn01.foxitsoftware.com/pub/foxit/reader/desktop/linux/${lib.versions.major version}.x/${
> +        lib.versions.majorMinor version
> +      }/en_us/FoxitReader.enu.setup.${version}.x64.run.tar.gz";

```suggestion
    url = "https://cdn01.foxitsoftware.com/pub/foxit/reader/desktop/linux/${lib.versions.major version}.x/${lib.versions.majorMinor version}/en_us/FoxitReader.enu.setup.${version}.x64.run.tar.gz";
```

we usually just opt for the long URL because breaking it does not improve to much.
