From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GVST: init at 0.0.1-beta
Date: Fri, 27 Nov 2020 01:30:10 +0000
Message-ID: <96190.rc531308019@nixpkgs.nixlore.dev>
In-Reply-To: <96190.patch.5d98a93dbce6@nixpkgs.nixlore.dev>
References: <96190@nixpkgs.nixlore.dev> <96190.patch.5d98a93dbce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96190#discussion_r531308019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/GVST/default.nix b/pkgs/applications/audio/GVST/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        - GTune - Chromatic tuner.
> +
> +        Instruments
> +        - GSinth - Mono synth using three continuous portamento sine generators.
> +        - GSinth2 - Extends GSinth by adding triangle, square and saw-tooth wave.
> +    '';
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.ezemtsov ];

```suggestion
    maintainers = with maintainers; [ ezemtsov ];
```
