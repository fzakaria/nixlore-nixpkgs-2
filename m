From: "aaronArinder" <aaronArinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 22:17:27 +0000
Message-ID: <215860.rc1103885513@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103723206@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103723206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103885513
X-GitHub-Login: aaronArinder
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

I think it's more about readability; folks expect `pname` and it causes (even slight) some mental overhead to read something different
