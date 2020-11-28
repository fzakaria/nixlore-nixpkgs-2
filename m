From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tap-plugins: init at 1.0.1
Date: Sat, 28 Nov 2020 05:50:00 +0000
Message-ID: <90580.rc531910559@nixpkgs.nixlore.dev>
In-Reply-To: <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
References: <90580@nixpkgs.nixlore.dev> <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90580#discussion_r531910559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tap-plugins/default.nix b/pkgs/applications/audio/tap-plugins/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      A number of LADSPA plugins including: TAP AutoPanner, TAP Chorus/Flanger, TAP DeEsser,
> +      TAP Dynamics (Mono & Stereo), TAP Equalizer and TAP Equalizer/BW, TAP Fractal Doubler, TAP Pink/Fractal Noise, 
> +      TAP Pitch Shifter, TAP Reflector, TAP Reverberator, TAP Rotary Speaker, TAP Scaling Limiter,
> +      TAP Sigmoid Booster, TAP Stereo Echo, TAP Tremolo, TAP TubeWarmth, TAP Vibrato.
> +    '';
> +    homepage = "http://tap-plugins.sourceforge.net/ladspa.html";
> +    license = stdenv.lib.licenses.gpl3;
> +    maintainers = [ stdenv.lib.maintainers.fps ];

```suggestion
  meta = with stdenv.lib; {
    description = "Tom's Audio Processing plugins";
    longDescription = ''
      A number of LADSPA plugins including: TAP AutoPanner, TAP Chorus/Flanger, TAP DeEsser,
      TAP Dynamics (Mono & Stereo), TAP Equalizer and TAP Equalizer/BW, TAP Fractal Doubler, TAP Pink/Fractal Noise, 
      TAP Pitch Shifter, TAP Reflector, TAP Reverberator, TAP Rotary Speaker, TAP Scaling Limiter,
      TAP Sigmoid Booster, TAP Stereo Echo, TAP Tremolo, TAP TubeWarmth, TAP Vibrato.
    '';
    homepage = "http://tap-plugins.sourceforge.net/ladspa.html";
    license = licenses.gpl3;
    maintainers = with maintainers; [ fps ];
```
