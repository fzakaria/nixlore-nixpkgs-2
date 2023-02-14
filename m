From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Tue, 14 Feb 2023 01:49:46 +0000
Message-ID: <215860.rc1105206362@nixpkgs.nixlore.dev>
In-Reply-To: <215860.rc1103723206@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.rc1103723206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1105206362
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

Indeed, by running `rg pname` in Nixpkgs, I have found 4527 occurrences of `repo = pname` against 33902 occurrences of `repo = "XXXX"`. This is appoximately 1/7.

So I don't believe readability arguments apply here.
