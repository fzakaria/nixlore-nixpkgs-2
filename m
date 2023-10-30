From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundfont-arachno: init at 1.0
Date: Mon, 30 Oct 2023 03:32:37 +0000
Message-ID: <258963.rc1375632797@nixpkgs.nixlore.dev>
In-Reply-To: <258963.r1703197825@nixpkgs.nixlore.dev>
References: <258963@nixpkgs.nixlore.dev> <258963.r1703197825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258963#discussion_r1375632797
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/soundfonts/arachno/default.nix b/pkgs/data/soundfonts/arachno/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "arachno";
> +  version = "1.0";
> +
> +  src = fetchzip {
> +    # Linked on http://www.arachnosoft.com/main/download.php?id=soundfont-sf2:
> +    url = "https://www.dropbox.com/s/2rnpya9ecb9m4jh/arachno-soundfont-${builtins.replaceStrings ["."] [""] version}-sf2.zip";
> +    sha256 = "sha256-Z5ETe0AKPCi4KlM2xOlNcyQn1xvCuor3S/tcrF+AwNQ=";

```suggestion
    hash = "sha256-Z5ETe0AKPCi4KlM2xOlNcyQn1xvCuor3S/tcrF+AwNQ=";
```
