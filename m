From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluto: 5.18.3 -> 5.18.4
Date: Mon, 11 Sep 2023 11:14:38 +0000
Message-ID: <254494.rc1321385803@nixpkgs.nixlore.dev>
In-Reply-To: <254494.patch.7de036faedfb@nixpkgs.nixlore.dev>
References: <254494@nixpkgs.nixlore.dev> <254494.patch.7de036faedfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254494#discussion_r1321385803
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/pluto/default.nix b/pkgs/applications/networking/cluster/pluto/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "5.18.4";
>  
>    src = fetchFromGitHub {
>      owner = "FairwindsOps";
>      repo = "pluto";
>      rev = "v${version}";
> -    sha256 = "sha256-D85+cT4bRVQwyrXs+NZJetRIHP3I7nbJKqOTjatoxwc=";
> +    sha256 = "sha256-/8ZJXy5FErLnnXpED0UL+xqOo4QZtmR1hpcSpVsE8mw=";

```suggestion
    hash = "sha256-/8ZJXy5FErLnnXpED0UL+xqOo4QZtmR1hpcSpVsE8mw=";
```
