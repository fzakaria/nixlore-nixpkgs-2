From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2luks: 0.2.19 -> 0.2.20, allow discards
Date: Wed, 03 Aug 2022 18:44:56 +0000
Message-ID: <184786.rc937020377@nixpkgs.nixlore.dev>
In-Reply-To: <184786.rc936624012@nixpkgs.nixlore.dev>
References: <184786@nixpkgs.nixlore.dev> <184786.rc936624012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184786#discussion_r937020377
X-GitHub-Login: prusnak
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

Please keep `rev = version;` - the referenced commit `210da1ce0fdd8a7259329b9cff636b4ab9929936` has been tagged as `0.2.20` so it should work correctly.
