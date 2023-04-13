From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] space-station-14-launcher: init at 0.20.5
Date: Thu, 13 Apr 2023 12:07:36 +0000
Message-ID: <222941.rc1165428487@nixpkgs.nixlore.dev>
In-Reply-To: <222941.patch.c768d8ff7292@nixpkgs.nixlore.dev>
References: <222941@nixpkgs.nixlore.dev> <222941.patch.c768d8ff7292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222941#discussion_r1165428487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-station-14-launcher/default.nix b/pkgs/games/space-station-14-launcher/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +  soundfont-fluid-fixed = runCommand "soundfont-fluid-fixed" { } ''
> +    mkdir -p "$out/share/soundfonts"
> +    ln -sf ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2 $out/share/soundfonts/FluidR3_GM.sf2
> +  '';
> +
> +in
> +buildFHSUserEnv rec {
> +  name = "${pname}-${rev}";

```suggestion
  name = "${pname}-${version}";
```
