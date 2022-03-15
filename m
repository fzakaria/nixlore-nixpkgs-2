From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fetchFromGitHub
Date: Tue, 15 Mar 2022 18:43:19 +0000
Message-ID: <164248.rc827304562@nixpkgs.nixlore.dev>
In-Reply-To: <164248@nixpkgs.nixlore.dev>
References: <164248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164248#discussion_r827304562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elmi-to-json.nix b/pkgs/development/compilers/elm/packages/elmi-to-json.nix
> @@ -1,15 +1,16 @@
> [...]
> -    url = "https://github.com/stoeffel/elmi-to-json";
> -    sha256 = "11j56vcyhijkwi9hzggkwwmxlhzhgm67ab2m7kxkhcbbqgpasa8n";
> +  src = fetchFromGitHub {
> +    owner = "stoeffel";
> +    repo = "elmi-to-json";
>      rev = "ae40d1aa1e3d6878f2af514e611d44890e7abc1e";
> +    sha256 = "sha256-Fimt7sNrMTj7PFUsdUx98EPaK+fzvQ9T5FNG6Nk2RYY=";
>      fetchSubmodules = true;

```suggestion
```
