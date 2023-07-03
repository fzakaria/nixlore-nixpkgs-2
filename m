From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.10 -> 2.2.11
Date: Mon, 03 Jul 2023 18:49:28 +0000
Message-ID: <233085.rc1251195386@nixpkgs.nixlore.dev>
In-Reply-To: <233085.patch.9258734d718d@nixpkgs.nixlore.dev>
References: <233085@nixpkgs.nixlore.dev> <233085.patch.9258734d718d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233085#discussion_r1251195386
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -13,37 +12,29 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "STJr";
>      repo = "SRB2";
> -    rev = "SRB2_release_${version}";
> -    sha256 = "03388n094d2yr5si6ngnggbqhm8b2l0s0qvfnkz49li9bd6a81gg";
> +    rev = "SRB2_release_${finalAttrs.version}";
> +    sha256 = "sha256-tyiXivJWjNnL+4YynUV6k6iaMs8o9HkHrp+qFj2+qvQ=";

```suggestion
    hash = "sha256-tyiXivJWjNnL+4YynUV6k6iaMs8o9HkHrp+qFj2+qvQ=";
```
