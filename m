From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 4.8.0 -> 5.15.0
Date: Sun, 07 Jan 2024 21:55:51 +0000
Message-ID: <252772.rc1444079401@nixpkgs.nixlore.dev>
In-Reply-To: <252772.patch.e23576ca09d2@nixpkgs.nixlore.dev>
References: <252772@nixpkgs.nixlore.dev> <252772.patch.e23576ca09d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252772#discussion_r1444079401
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcs/default.nix b/pkgs/games/gcs/default.nix
> @@ -1,78 +1,72 @@
> [...]
> -  };
> -  library = fetchFromGitHub {
> -    owner = "richardwilkes";
> -    repo = "gcs_library";
> -    rev = "gcs-4.8.0";
> -    sha256 = "085jpp9mpv5kw00zds9sywmfq31mrlbrgahnwcjkx0z9i22amz4g";
> +    rev = "v${version}";
> +    sha256 = "sha256-1xiAFA28VDCYyP/4lM3yuznbd+1HUPrinf7s/vBSrD8=";

```suggestion
    hash = "sha256-1xiAFA28VDCYyP/4lM3yuznbd+1HUPrinf7s/vBSrD8=";
```
