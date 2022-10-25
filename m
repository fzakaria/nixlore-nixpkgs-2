From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dm-sans: init at 1.002
Date: Tue, 25 Oct 2022 23:08:31 +0000
Message-ID: <194771.rc1005046284@nixpkgs.nixlore.dev>
In-Reply-To: <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
References: <194771@nixpkgs.nixlore.dev> <194771.patch.6054e49c0228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194771#discussion_r1005046284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/dm-sans/default.nix b/pkgs/data/fonts/dm-sans/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "dm-sans";
> +  version = "1.002";
> +
> +  src = fetchzip {
> +    name = "${pname}-${version}";
> +    url =
> +      "https://github.com/googlefonts/dm-fonts/releases/download/v1.002/DeepMindSans_v${version}.zip";

```suggestion
    url = "https://github.com/googlefonts/dm-fonts/releases/download/v1.002/DeepMindSans_v${version}.zip";
```
