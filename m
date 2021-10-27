From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markmind: init at 1.3.1
Date: Wed, 27 Oct 2021 18:32:21 +0000
Message-ID: <143197.rc737742331@nixpkgs.nixlore.dev>
In-Reply-To: <143197.patch.12eb625292c0@nixpkgs.nixlore.dev>
References: <143197@nixpkgs.nixlore.dev> <143197.patch.12eb625292c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143197#discussion_r737742331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/markmind/default.nix b/pkgs/applications/misc/markmind/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "markmind";
> +  version = "1.3.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/MarkMindCkm/Mark-Mind/releases/download/v${version}/Mark.Mind-${version}.AppImage";
> +    name = "markmind-${version}.AppImage";

```suggestion
```
