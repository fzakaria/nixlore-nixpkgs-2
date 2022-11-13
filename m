From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 1.6.0 -> 1.7.0
Date: Sun, 13 Nov 2022 20:17:43 +0000
Message-ID: <201045.rc1020958069@nixpkgs.nixlore.dev>
In-Reply-To: <201045.rc1020957471@nixpkgs.nixlore.dev>
References: <201045@nixpkgs.nixlore.dev> <201045.rc1020957471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201045#discussion_r1020958069
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "1.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "rui314";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-IXXyZZw1Tp/s9YkPR5Y+A6LpvaRo+XfA8UJBtt5Bjmg=";
> +    hash = "sha256-IXXyZZw1Tp/s9YkPR5Y+A6LpvaRo+XfA8UJBtt5Bjmh=";

This hash is incorrect, it should be `sha256-hSDGVS3Q0LJ7HZPz6/kSRK+9XejETra5FloeEMrkdLg=`.
