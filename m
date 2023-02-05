From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: 1.0.4 -> 1.2.0
Date: Sun, 05 Feb 2023 14:29:05 +0000
Message-ID: <214751.rc1096711325@nixpkgs.nixlore.dev>
In-Reply-To: <214751.patch.e0be32cc778b@nixpkgs.nixlore.dev>
References: <214751@nixpkgs.nixlore.dev> <214751.patch.e0be32cc778b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214751#discussion_r1096711325
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -11,13 +11,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ggerganov";
>      repo = "whisper.cpp";
> -    rev = version;
> -    sha256 = "sha256-lw+POI47bW66NlmMPJKAkqAYhOnyGaFqcS2cX5LRBbk=";
> +    rev = "v${version}" ;
> +    sha256 = "sha256-7/10t1yE7Gbs+cyj8I9vJoDeaxEz9Azc2j3f6QCjDGM=";

```suggestion
    rev = "refs/tags/v${version}" ;
    hash = "sha256-7/10t1yE7Gbs+cyj8I9vJoDeaxEz9Azc2j3f6QCjDGM=";
```
