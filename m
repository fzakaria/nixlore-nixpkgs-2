From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tts: 0.0.9 -> 0.0.11
Date: Thu, 15 Apr 2021 01:46:59 +0000
Message-ID: <119501.rc613701543@nixpkgs.nixlore.dev>
In-Reply-To: <119501.patch.a7ee5158ab29@nixpkgs.nixlore.dev>
References: <119501@nixpkgs.nixlore.dev> <119501.patch.a7ee5158ab29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119501#discussion_r613701543
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -12,19 +12,18 @@
> [...]
> -  version = "0.0.9";
> +  version = "0.0.11";
>  
>    src = fetchFromGitHub {
> -    owner = "mozilla";
> +    owner = "coqui-ai";
>      repo = "TTS";
>      rev = "df5899daf4ba4ec89544edf94f9c2e105c544461";

shouldn't the rev also change?
