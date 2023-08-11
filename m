From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuked-md: init at 1.2
Date: Fri, 11 Aug 2023 15:25:02 +0000
Message-ID: <248513.rc1291505232@nixpkgs.nixlore.dev>
In-Reply-To: <248513.rc1291226318@nixpkgs.nixlore.dev>
References: <248513@nixpkgs.nixlore.dev> <248513.rc1291226318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248513#discussion_r1291505232
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/nuked-md/default.nix b/pkgs/applications/emulators/nuked-md/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    owner = "nukeykt";
> +    repo = "Nuked-MD";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-Pe+TSu9FBUhxtACq+6jMbrUxiwKLOJgQbEcmUrcrjMs=";
> +  };
> +
> +  postPatch = ''
> +    # Interesting detail about our SDL2 packaging:

This is one of those problematic quirks of interfacing with other things besides Nix.
