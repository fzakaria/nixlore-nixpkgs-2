From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 04 Mar 2022 13:24:50 +0000
Message-ID: <162538.rc819566503@nixpkgs.nixlore.dev>
In-Reply-To: <162538.rc819479324@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.rc819479324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r819566503
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
> @@ -13,19 +13,45 @@
> [...]
> +    jedi
> +    pyopenssl
> +    pytestCheckHook
> +    trustme
> +    yapf
> +  ];
> +
> +  preCheck = ''

Agree to disagree.
