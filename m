From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rencode: switch to fetchFromGitHub
Date: Sun, 13 Mar 2022 23:58:52 +0000
Message-ID: <163576.rc825523631@nixpkgs.nixlore.dev>
In-Reply-To: <163576.patch.931c3c389aba@nixpkgs.nixlore.dev>
References: <163576@nixpkgs.nixlore.dev> <163576.patch.931c3c389aba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163576#discussion_r825523631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rencode/default.nix b/pkgs/development/python-modules/rencode/default.nix
> @@ -1,17 +1,18 @@
> [...]
>    version = "git20150810";
>  
> -  src = fetchgit {
> -    url = "https://github.com/aresch/rencode";
> +  src = fetchFromGitHub {
> +    owner = "aresch";
> +    repo = "rencode";
>      rev = "b45e04abdca0dea36e383a8199783269f186c99e";

```suggestion
    rev = "v${version}";
```
