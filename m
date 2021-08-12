From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Thu, 12 Aug 2021 09:47:38 +0000
Message-ID: <131526.rc687560020@nixpkgs.nixlore.dev>
In-Reply-To: <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r687560020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
> @@ -0,0 +1,89 @@
> [...]
> +    "dragonflybin"
> +    "bin"
> +    "fstbin"
> +    "lmbin"
> +  ];
> +
> +  configurePhase = ''
> +    patchShebangs .

This belongs into postPatch and please be more specific what needs patching.
