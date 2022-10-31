From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linja-pi-pu-lukin: init at unstable-2021-10-29
Date: Mon, 31 Oct 2022 19:54:57 +0000
Message-ID: <194820.rc1009805538@nixpkgs.nixlore.dev>
In-Reply-To: <194820.patch.5d4321b70390@nixpkgs.nixlore.dev>
References: <194820@nixpkgs.nixlore.dev> <194820.patch.5d4321b70390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194820#discussion_r1009805538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/linja-pi-pu-lukin/default.nix b/pkgs/data/fonts/linja-pi-pu-lukin/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    install -D $downloadedFile $out/share/fonts/opentype/${pname}.otf
> +  '';
> +
> +  sha256 = "sha256-7PnjvW/04CGLGGoFiDco2Xlqy0TzECpDSUFrCHkMRxQ=";
> +
> +  meta = with lib; {
> +    description =
> +      "a sitelen pona font resembling the style found in Toki Pona: The Language of Good (lipu pu), by jan Sa";

```suggestion
    description = "A sitelen pona font resembling the style found in Toki Pona: The Language of Good (lipu pu), by jan Sa.";
```
