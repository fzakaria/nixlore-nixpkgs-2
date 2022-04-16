From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowPhaser: init at 1.1.1
Date: Sat, 16 Apr 2022 00:48:09 +0000
Message-ID: <162097.rc851565834@nixpkgs.nixlore.dev>
In-Reply-To: <162097.patch.f33c02c4311d@nixpkgs.nixlore.dev>
References: <162097@nixpkgs.nixlore.dev> <162097.patch.f33c02c4311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162097#discussion_r851565834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowPhaser/default.nix b/pkgs/applications/audio/ChowPhaser/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    cp -r VST3/ChowPhaserStereo.vst3 $out/lib/vst3
> +    cp Standalone/ChowPhaserStereo  $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jatinchowdhury18/ChowPhaser";
> +    description =
> +      "Phaser effect based loosely on the Schulte Compact Phasing 'A'";

```suggestion
    description = "Phaser effect based loosely on the Schulte Compact Phasing 'A'";
```
