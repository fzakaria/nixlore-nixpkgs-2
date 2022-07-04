From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sierra-breeze-enhanced: 1.0.3 -> 1.1.0
Date: Mon, 04 Jul 2022 14:50:53 +0000
Message-ID: <180062.rc913075991@nixpkgs.nixlore.dev>
In-Reply-To: <180062.patch.e31c8a8c935b@nixpkgs.nixlore.dev>
References: <180062@nixpkgs.nixlore.dev> <180062.patch.e31c8a8c935b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180062#discussion_r913075991
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "1.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "kupiqu";
>      repo = "SierraBreezeEnhanced";
>      rev = "V${version}";
> -    sha256 = "0kqbfn1jqsbii3hqcqlb93x8cg8dyh5mf66i9r237w41knks5mnw";
> +    sha256 = "G1Ra7ld34AMPLZM0+3iEJHRFRMHVewZKTTXfmiu7PAk=";

```suggestion
    sha256 = "sha256-G1Ra7ld34AMPLZM0+3iEJHRFRMHVewZKTTXfmiu7PAk=";
```
