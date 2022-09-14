From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qolibri: 2019-07-22 -> 2.1.4
Date: Wed, 14 Sep 2022 09:53:22 +0000
Message-ID: <191139.rc970583399@nixpkgs.nixlore.dev>
In-Reply-To: <191139.patch.9aee5a87d047@nixpkgs.nixlore.dev>
References: <191139@nixpkgs.nixlore.dev> <191139.patch.9aee5a87d047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191139#discussion_r970583399
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qolibri/default.nix b/pkgs/applications/misc/qolibri/default.nix
> @@ -3,20 +3,24 @@
> [...]
>      repo = "qolibri";
> -    rev = "b58f9838d39300cba444eba725a369181c5d746b";
> -    sha256 = "0kcc6dvbcmq9y7hk8mp23pydiaqz6f0clg64d1f2y04ppphmah42";
> +    rev = "c7f2a648d761b8367a00cae11977df2154fa630e";
> +    sha256 = "jyLF1MKDVH0Lt8lw+O93b+LQ4J+s42O3hebthJk83hg=";
>    };
>  
>    nativeBuildInputs = [ pkg-config cmake ];

```suggestion
  nativeBuildInputs = [ pkg-config cmake qttools wrapQtAppsHook ];
```
