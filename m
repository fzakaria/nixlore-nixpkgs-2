From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundfont-arachno: init at 1.0
Date: Mon, 30 Oct 2023 03:32:52 +0000
Message-ID: <258963.rc1375632898@nixpkgs.nixlore.dev>
In-Reply-To: <258963.r1703197825@nixpkgs.nixlore.dev>
References: <258963@nixpkgs.nixlore.dev> <258963.r1703197825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258963#discussion_r1375632898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/soundfonts/arachno/default.nix b/pkgs/data/soundfonts/arachno/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm444 Arachno*.sf2 $out/share/soundfonts/arachno.sf2
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "General MIDI-compliant bank, aimed at enhancing the realism of your MIDI files and arrangements.";

```suggestion
    description = "General MIDI-compliant bank, aimed at enhancing the realism of your MIDI files and arrangements";
```
<https://nixos.org/manual/nixpkgs/unstable/#var-meta-description>
