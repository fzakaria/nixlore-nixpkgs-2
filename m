From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensk-udev-rules: init at ctap2.0
Date: Sat, 06 Aug 2022 14:06:04 +0000
Message-ID: <184966.rc939532538@nixpkgs.nixlore.dev>
In-Reply-To: <184966.patch.6509c18c73b6@nixpkgs.nixlore.dev>
References: <184966@nixpkgs.nixlore.dev> <184966.patch.6509c18c73b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184966#discussion_r939532538
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/opensk-udev-rules/default.nix b/pkgs/os-specific/linux/opensk-udev-rules/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +## Usage
> +# In NixOS, simply add this package to services.udev.packages:
> +#   services.udev.packages = [ pkgs.opensk-udev-rules ];
> +stdenv.mkDerivation rec {
> +  pname = "opensk-udev-rules";
> +  version = "FIDO certified CTAP2.0 firmware";

```suggestion
  version = "2.0";
```
