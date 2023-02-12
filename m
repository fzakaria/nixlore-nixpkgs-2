From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 22:36:24 +0000
Message-ID: <215860.rc1103888254@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103723206@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103723206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103888254
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-staging/default.nix b/pkgs/applications/emulators/dosbox-staging/default.nix
> @@ -20,22 +25,17 @@
> [...]
>    version = "0.80.1";
>  
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = "v${version}";
> +    owner = "dosbox-staging";
> +    repo = "dosbox-staging";

I have encontered parties on both sides. Many believe that indeed pname all around confounds more than helps.

Given that there are many examples where `pname != src.repo` already, I believe I am justified to not parameterize `pname` all around, especially when defining sources.
