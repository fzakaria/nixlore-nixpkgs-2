From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartender: init at 4.2.21
Date: Fri, 30 Jun 2023 06:13:23 +0000
Message-ID: <240618.rc1247476049@nixpkgs.nixlore.dev>
In-Reply-To: <240618.patch.6482536377fb@nixpkgs.nixlore.dev>
References: <240618@nixpkgs.nixlore.dev> <240618.patch.6482536377fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240618#discussion_r1247476049
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/bartender/default.nix b/pkgs/os-specific/darwin/bartender/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "bartender";
> +  version = "4.2.21";
> +
> +  src = fetchurl {
> +    name = "Bartender 4.dmg";
> +    url = "https://www.macbartender.com/B2/updates/${builtins.replaceStrings [ "." ] [ "-" ] version}/Bartender%204.dmg";
> +    sha256 = "sha256-KL4Wy8adGiYmxaDkhGJjwobU5szpW2j7ObgHyp02Dow=";

```suggestion
    hash = "sha256-KL4Wy8adGiYmxaDkhGJjwobU5szpW2j7ObgHyp02Dow=";
```
