From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.1.2 -> 0.1.3
Date: Thu, 07 Apr 2022 11:15:02 +0000
Message-ID: <167689.rc845012769@nixpkgs.nixlore.dev>
In-Reply-To: <167689.patch.eed1123ed1d1@nixpkgs.nixlore.dev>
References: <167689@nixpkgs.nixlore.dev> <167689.patch.eed1123ed1d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167689#discussion_r845012769
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -1,22 +1,23 @@
> [...]
>      };
>    };
>  in
>  stdenv.mkDerivation {
>    pname = "scala-cli";
>    inherit version;
> -  nativeBuildInputs = [ autoPatchelfHook installShellFiles ];
> +  nativeBuildInputs = [ installShellFiles ]

This is a fix backported from #163924. That one isn't on master yet, so I'm including it here, hopefully shouldn't conflict as I used the same lines 🤞
