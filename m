From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 10:06:28 +0000
Message-ID: <242616.rc1258021035@nixpkgs.nixlore.dev>
In-Reply-To: <242616.patch.886711387b87@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.patch.886711387b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1258021035
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vital/default.nix b/pkgs/applications/audio/vital/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = ./updater.sh;
> +
> +  meta = with lib; {
> +    description = "Spectral warping wavetable synth.";

```suggestion
    description = "Spectral warping wavetable synth";
```
Please remove the trailing period.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
