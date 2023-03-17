From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 11:25:31 +0000
Message-ID: <221229.rc1140112573@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140112573
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,372 @@
> [...]
> +  version = "2.1.60";
> +  rev = "76d8807315fcc2675e7fa44d9ddf3d4608efc487";
> +
> +  src = fetchFromGitHub {
> +    owner = "ankitects";
> +    repo = "anki";
> +    rev = version;
> +    sha256 = "sha256-hNrf6asxF7r7QK2XO150yiRjyHAYKN8OFCFYX0SAiwA=";

```suggestion
    hash = "sha256-hNrf6asxF7r7QK2XO150yiRjyHAYKN8OFCFYX0SAiwA=";
```
