From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny: init at 1.6.1
Date: Mon, 08 Nov 2021 14:47:58 +0000
Message-ID: <136033.rc744795272@nixpkgs.nixlore.dev>
In-Reply-To: <136033.patch.a76dcd5293dc@nixpkgs.nixlore.dev>
References: <136033@nixpkgs.nixlore.dev> <136033.patch.a76dcd5293dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136033#discussion_r744795272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny/default.nix b/pkgs/applications/networking/instant-messengers/cinny/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "cinny";
> +  version = "1.4.0";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/ajbura/cinny/releases/download/v${version}/cinny-v${version}.tar.gz";

```suggestion
    url = "https://github.com/ajbura/cinny/releases/download/v${version}/cinny-v${version}.tar.gz";
```
