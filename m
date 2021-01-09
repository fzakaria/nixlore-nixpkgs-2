From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxefmsynth: init at 1.3.5
Date: Sat, 09 Jan 2021 18:35:54 +0000
Message-ID: <108859.rc554458126@nixpkgs.nixlore.dev>
In-Reply-To: <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
References: <108859@nixpkgs.nixlore.dev> <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108859#discussion_r554458126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/oxefmsynth/default.nix b/pkgs/applications/audio/oxefmsynth/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +let
> +
> +  vst-sdk = stdenv.mkDerivation rec {
> +    name = "vstsdk3610_11_06_2018_build_37";
> +    src = requireFile {
> +      name = "${name}.zip";
> +      url =
> +        "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip";

```suggestion
      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip";
```
