From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.0->0.19.1
Date: Sat, 11 Mar 2023 07:40:09 +0000
Message-ID: <220533.rc1133048210@nixpkgs.nixlore.dev>
In-Reply-To: <220533.patch.16a5e2dd58f8@nixpkgs.nixlore.dev>
References: <220533@nixpkgs.nixlore.dev> <220533.patch.16a5e2dd58f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220533#discussion_r1133048210
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -24,21 +24,21 @@
> [...]
>      inherit pname version;
> -    hash = "sha256:0995bavlv8s9j0127ncq3yzy5p72lam9qgpswyjfanc6l01q87lf";
> +    hash = "sha256-qnbHclqlpxH2N0vFzYO+eKrmjHSCljWp7Qc81MCfA64=";
>    };
> 
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "click-log>=0.3.0, <0.4.0" "click-log>=0.3.0, <0.5.0"

You can use `pythonRelaxDepsHook`.
