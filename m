From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiatracker: init at 1.3
Date: Wed, 23 Mar 2022 10:45:21 +0000
Message-ID: <158645.rc833113035@nixpkgs.nixlore.dev>
In-Reply-To: <158645.patch.35c11a3190c6@nixpkgs.nixlore.dev>
References: <158645@nixpkgs.nixlore.dev> <158645.patch.35c11a3190c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158645#discussion_r833113035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tiatracker/default.nix b/pkgs/applications/audio/tiatracker/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    install -Dm644 data/keymap.cfg $out/share/tiatracker/keymap.cfg.sample
> +    cp -r songs $out/share/tiatracker/songs
> +    install -Dm644 data/TIATracker_manual.pdf $out/share/doc/tiatracker/TIATracker_manual.pdf
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    inherit description;

```suggestion
    description = "Music tracker for making Atari VCS 2600 music";
```
