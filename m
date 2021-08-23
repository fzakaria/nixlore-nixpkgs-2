From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Mon, 23 Aug 2021 11:21:50 +0000
Message-ID: <131526.rc693884178@nixpkgs.nixlore.dev>
In-Reply-To: <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.patch.25afe58b96c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r693884178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
> @@ -0,0 +1,94 @@
> [...]
> +    "bin"
> +    "fstbin"
> +    "lmbin"
> +  ];
> +
> +  postPatch = ''
> +    # Replace the shebangs for the various build scripts
> +    patchShebangs .

Can you please list the files that need patching or at least the directories? Checking all files is incredible slow.
