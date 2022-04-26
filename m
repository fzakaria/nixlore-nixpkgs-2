From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 26 Apr 2022 11:42:07 +0000
Message-ID: <161788.rc858612270@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.7481fa9135ab@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.7481fa9135ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r858612270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "calamares-nixos-extensions";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "NixOS";
> +    repo = "calamares-nixos-extensions";
> +    rev = "${version}";

```suggestion
    rev = version;
```
