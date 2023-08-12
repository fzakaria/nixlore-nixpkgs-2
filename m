From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwvucontrol: init at 0.2
Date: Sat, 12 Aug 2023 00:00:10 +0000
Message-ID: <248602.rc1291904081@nixpkgs.nixlore.dev>
In-Reply-To: <248602.patch.09d7be2f721b@nixpkgs.nixlore.dev>
References: <248602@nixpkgs.nixlore.dev> <248602.patch.09d7be2f721b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248602#discussion_r1291904081
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pipewire
> +    wireplumber
> +  ];
> +
> +  meta = with lib; {
> +    description = "Pipewire Volume Control";
> +    homepage = "https://github.com/saivert/pwvucontrol";
> +    license = licenses.gpl3Plus;

Can you also add the `mainProgram` in here?
