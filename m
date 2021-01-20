From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsc-safenet: init at 10.0.37-0
Date: Wed, 20 Jan 2021 18:28:34 +0000
Message-ID: <110193.rc561183018@nixpkgs.nixlore.dev>
In-Reply-To: <110193.patch.27f2f35a06a8@nixpkgs.nixlore.dev>
References: <110193@nixpkgs.nixlore.dev> <110193.patch.27f2f35a06a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110193#discussion_r561183018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-safenet/default.nix b/pkgs/tools/security/pcsc-safenet/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +stdenv.mkDerivation rec {
> +
> +  pname = "pcsc-safenet";
> +  version = "10.0.37-0";
> +
> +  # https://aur.archlinux.org/packages/sac-core/
> +  src = fetchurl {
> +    url = "https://storage.spidlas.cz/public/soft/safenet/SafenetAuthenticationClient-core-10.0.37-0_amd64.deb";

```suggestion
    url = "https://storage.spidlas.cz/public/soft/safenet/SafenetAuthenticationClient-core${version}_amd64.deb";
```
