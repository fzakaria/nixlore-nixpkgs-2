From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 00:07:19 +0000
Message-ID: <123954.rc795106548@nixpkgs.nixlore.dev>
In-Reply-To: <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.patch.3ddec205563c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795106548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  vst-sdk = stdenv.mkDerivation rec {
> +    name = "vstsdk366_27_06_2016_build_61";
> +    src = requireFile {
> +      name = "${name}.zip";
> +      url =
> +        "https://www.steinberg.net/sdk_downloads/vstsdk366_27_06_2016_build_61.zip";

```suggestion
      url = "https://www.steinberg.net/sdk_downloads/vstsdk366_${version}.zip";
```
