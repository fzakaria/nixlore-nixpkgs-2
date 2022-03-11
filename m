From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rencode: switch to fetchFromGitHub
Date: Fri, 11 Mar 2022 15:34:43 +0000
Message-ID: <163576.rc824829565@nixpkgs.nixlore.dev>
In-Reply-To: <163576.patch.931c3c389aba@nixpkgs.nixlore.dev>
References: <163576@nixpkgs.nixlore.dev> <163576.patch.931c3c389aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163576#discussion_r824829565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rencode/default.nix b/pkgs/development/python-modules/rencode/default.nix
> @@ -1,17 +1,19 @@
> [...]
> -    url = "https://github.com/aresch/rencode";
> +  src = fetchFromGitHub {
> +    owner = "aresch";
> +    repo = "rencode";
>      rev = "b45e04abdca0dea36e383a8199783269f186c99e";
> -    sha256 = "b4bd82852d4220e8a9493d3cfaecbc57b1325708a2d48c0f8acf262edb10dc40";
> +    sha256 = "sha256-tL2ChS1CIOipST08+uy8V7EyVwii1IwPis8mLtsQ3EA=";
> +    fetchSubmodules = true;

```suggestion
```
The repo has no submodules.
