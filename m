From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 10:26:47 +0000
Message-ID: <242616.rc1258044970@nixpkgs.nixlore.dev>
In-Reply-To: <242616.rc1258025780@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.rc1258025780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1258044970
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vital/default.nix b/pkgs/applications/audio/vital/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  passthru.updateScript = ./updater.sh;
> +
> +  meta = with lib; {
> +    description = "Spectral warping wavetable synth.";
> +    homepage = "https://vital.audio/";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;

Possibly. The source code release of Vital hasn't been updated in quite some time. (It is for version 1.0.7.) Hopefully it will receive updates soon, but until that happens, I would consider Vital to be proprietary software. Not to mention the assets that Vital comes with that are not allowed to be included in FOSS versions of the codebase, such as DISTRHO's Vitalium. What do you think? It could be worth including.
