From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuked-md: init at 1.2
Date: Fri, 11 Aug 2023 12:02:34 +0000
Message-ID: <248513.rc1291258612@nixpkgs.nixlore.dev>
In-Reply-To: <248513.rc1291226318@nixpkgs.nixlore.dev>
References: <248513@nixpkgs.nixlore.dev> <248513.rc1291226318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248513#discussion_r1291258612
X-GitHub-Login: OPNA2608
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

I don't really expect to change the comment until the used `SDL2` doesn't exhibit this problem, at which point the part this is a comment to will be obsolete & removed anyway, but I generally agree with you on this. I'm just more used to reviewers complaining about the exact opposite situation, demanding to move the comment into the phase…
