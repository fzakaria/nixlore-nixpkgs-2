From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/games: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 21:36:44 +0000
Message-ID: <138531.rc711806548@nixpkgs.nixlore.dev>
In-Reply-To: <138531.patch.4a6c33d2ba7d@nixpkgs.nixlore.dev>
References: <138531@nixpkgs.nixlore.dev> <138531.patch.4a6c33d2ba7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138531#discussion_r711806548
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stuntrally/default.nix b/pkgs/games/stuntrally/default.nix
> @@ -1,34 +1,61 @@
> [...]
> -
> -  tracks = fetchurl {
> -    url = "https://github.com/stuntrally/tracks/archive/${version}.tar.gz";
> -    sha256 = "0x6lgpa4c2grl0vrhqrcs7jcysa3mmvpdl1v5xa0dsf6vkvfr0zs";
> +  tracks = fetchFromGitHub {
> +    owner = "stuntrally";
> +    repo = "tracks";
> +    rev = "2.6.1";

```suggestion
    rev = version;
```
