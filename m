From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.7.0 -> 0.8.1
Date: Tue, 28 Feb 2023 19:02:05 +0000
Message-ID: <217986.rc1120633319@nixpkgs.nixlore.dev>
In-Reply-To: <217986.patch.66e579a85650@nixpkgs.nixlore.dev>
References: <217986@nixpkgs.nixlore.dev> <217986.patch.66e579a85650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217986#discussion_r1120633319
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
> @@ -21,28 +21,19 @@
> [...]
>    outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "libjxl";
>      repo = "libjxl";
>      rev = "v${version}";
> -    sha256 = "sha256-9DBLQ/gMyy2ZUm7PCWYJ7XOzkgQM0cAewJZzMNo8UPs=";
> +    sha256 = "sha256-WWuvUTMrlR6ePbEs01ulLnuMiUqGrh4qELWFh0QMaGU=";

```suggestion
    hash = "sha256-WWuvUTMrlR6ePbEs01ulLnuMiUqGrh4qELWFh0QMaGU=";
```
idk if we have any standard for this now, but IMO it makes sense to start switching, now that we use SRI hashes.
