From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 14:12:58 +0000
Message-ID: <170464.rc914891559@nixpkgs.nixlore.dev>
In-Reply-To: <170464.patch.1b1684c21f0b@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.patch.1b1684c21f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r914891559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Libre and modular OSC / MIDI controller";
> +    homepage = "https://openstagecontrol.ammd.net/";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ lilyinstarlight ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "i686-linux" "armv7l-linux" ];

```suggestion
    platforms = platforms.linux;
```
