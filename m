From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowCentaur: init at 1.4.0
Date: Sun, 30 Jan 2022 00:04:40 +0000
Message-ID: <136761.rc795106424@nixpkgs.nixlore.dev>
In-Reply-To: <136761.patch.308a806d9a2e@nixpkgs.nixlore.dev>
References: <136761@nixpkgs.nixlore.dev> <136761.patch.308a806d9a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136761#discussion_r795106424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowCentaur/default.nix b/pkgs/applications/audio/ChowCentaur/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cd ChowCentaur/ChowCentaur_artefacts/Release
> +    cp -r LV2/ChowCentaur.lv2 $out/lib/lv2
> +    cp -r VST3/ChowCentaur.vst3 $out/lib/vst3
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Digital emulation of the Klon Centaur guitar pedal using RNNs, Wave Digital Filters, and more";

```suggestion
    description = "Digital emulation of the Klon Centaur guitar pedal using RNNs, Wave Digital Filters, and more";
```
