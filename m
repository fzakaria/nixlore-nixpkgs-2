From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proggyfonts: rename name to pname&version
Date: Tue, 04 Oct 2022 13:39:22 +0000
Message-ID: <193937.rc986879945@nixpkgs.nixlore.dev>
In-Reply-To: <193937.patch.4d88bdcc52c1@nixpkgs.nixlore.dev>
References: <193937@nixpkgs.nixlore.dev> <193937.patch.4d88bdcc52c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193937#discussion_r986879945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/proggyfonts/default.nix b/pkgs/data/fonts/proggyfonts/default.nix
> @@ -1,35 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "proggyfonts";
> +  version = "0.1";
>  
>    src = fetchurl {
> -    url = "https://web.archive.org/web/20150801042353/http://kaictl.net/software/proggyfonts-0.1.tar.gz";
> -    sha256 = "1plcm1sjpa3hdqhhin48fq6zmz3ndm4md72916hd8ff0w6596q0n";
> +    url = "https://web.archive.org/web/20150801042353/http://kaictl.net/software/${pname}-${version}.tar.gz";

```suggestion
    url = "https://web.archive.org/web/20150801042353/http://kaictl.net/software/proggyfonts-${version}.tar.gz";
```
