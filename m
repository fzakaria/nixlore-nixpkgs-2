From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmu: init at 1.0.3
Date: Sat, 02 Oct 2021 21:25:28 +0000
Message-ID: <140185.rc720730867@nixpkgs.nixlore.dev>
In-Reply-To: <140185.rc720663287@nixpkgs.nixlore.dev>
References: <140185@nixpkgs.nixlore.dev> <140185.rc720663287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185#discussion_r720730867
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsmu/default.nix b/pkgs/development/libraries/libsmu/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    doxygen
> +  ]
> +  ++ lib.optionals (pythonSupport) [
> +    python
> +    cython
> +    python.pkgs.setuptools
> +  ]
> +  ;

sorry for the late reply, github always fails to update my open tab...

i think i know why you find it odd
i know why i wrote it like that
and nixpkgs-fmt agrees with me
`0 / 1 would have been reformatted`

i like separating the semicolon when joining lists, it makes for easier per-line editing and neater diffs
if there was a style guide for nixpkgs i'd be willing to follow that, but lacking that, i'd like to stick to what i like
