From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 04 Mar 2022 11:09:09 +0000
Message-ID: <162538.rc819479324@nixpkgs.nixlore.dev>
In-Reply-To: <162538.patch.1295bdd6d4dd@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.patch.1295bdd6d4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r819479324
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postPatch = ''
```
