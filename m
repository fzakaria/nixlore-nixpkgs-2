From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 14:13:43 +0000
Message-ID: <170464.rc914892452@nixpkgs.nixlore.dev>
In-Reply-To: <170464.patch.1b1684c21f0b@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.patch.1b1684c21f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r914892452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +      categories = [ "Network" "Audio" "AudioVideo" "Midi" ];
> +      startupWMClass = "open-stage-control";
> +    })
> +  ];
> +
> +  passthru.tests = {
> +    # test to make sure executable runs
> +    help = runCommand "${open-stage-control.name}-help-test" {} ''

This should be done like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/gpp/default.nix#L16
