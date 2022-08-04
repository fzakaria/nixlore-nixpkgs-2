From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2luks: 0.2.19 -> 0.2.20, allow discards
Date: Thu, 04 Aug 2022 09:33:29 +0000
Message-ID: <184786.rc937565302@nixpkgs.nixlore.dev>
In-Reply-To: <184786.rc936624012@nixpkgs.nixlore.dev>
References: <184786@nixpkgs.nixlore.dev> <184786.rc936624012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184786#discussion_r937565302
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fido2luks/default.nix b/pkgs/tools/security/fido2luks/default.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "0.2.20";
>  
>    src = fetchFromGitHub {
>      owner = "shimunn";
>      repo = pname;
> -    rev = version;
> -    sha256 = "sha256-o21KdsAE9KznobdMMKfVmVnENsLW3cMZjssnrsoN+KY=";
> +    rev = "210da1ce0fdd8a7259329b9cff636b4ab9929936";

Hmm yeah, not sure what I was thinking there. I've amended the first commit to keep `rev = version;`.
