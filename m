From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jamulus: 3.8.2 -> 3.10.0
Date: Sun, 10 Sep 2023 23:10:18 +0000
Message-ID: <254380.rc1320882585@nixpkgs.nixlore.dev>
In-Reply-To: <254380.patch.776debdeacc7@nixpkgs.nixlore.dev>
References: <254380@nixpkgs.nixlore.dev> <254380.patch.776debdeacc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254380#discussion_r1320882585
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -1,18 +1,33 @@
> [...]
> -  version = "3.8.2";
> +  version = "r3_10_0";
>    src = fetchFromGitHub {
>      owner = "jamulussoftware";
>      repo = "jamulus";
> -    rev = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
> -    sha256 = "sha256-K2HznkntDhp+I8DHJk5Cuh5cR8yjwfzX+pGGzS8yVLQ=";
> +    rev = version;

```suggestion
    rev = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
```
