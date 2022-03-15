From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Tue, 15 Mar 2022 18:39:14 +0000
Message-ID: <164248.rc827301372@nixpkgs.nixlore.dev>
In-Reply-To: <164248@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#discussion_r827301372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-format-markdown.nix b/pkgs/development/compilers/elm/packages/elm-format-markdown.nix
> @@ -1,11 +1,12 @@
> [...]
> -    url = "https://github.com/avh4/elm-format";
> -    sha256 = "0bcjkcs1dy1csz0mpk7d4b5wf93fsj9p86x8fp42mb0pipdd0bh6";
> +  src = fetchFromGitHub {
> +    owner = "avh4";
> +    repo = "elm-format";
>      rev = "80f15d85ee71e1663c9b53903f2b5b2aa444a3be";
> +    sha256 = "sha256-Bi7Q2o0XrCrIdagbdJPUbiTHyyLtzFvB1yz4FjSbki0=";
>      fetchSubmodules = true;

```suggestion
```
