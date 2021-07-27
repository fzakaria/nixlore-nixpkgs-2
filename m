From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts: 0.1.2 -> 0.1.3
Date: Tue, 27 Jul 2021 10:13:30 +0000
Message-ID: <131598.rc677312148@nixpkgs.nixlore.dev>
In-Reply-To: <131598.patch.b3cde793bf63@nixpkgs.nixlore.dev>
References: <131598@nixpkgs.nixlore.dev> <131598.patch.b3cde793bf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131598#discussion_r677312148
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -10,26 +10,19 @@
>  # $ tts-server --model_name tts_models/en/ljspeech/glow-tts --vocoder_name vocoder_models/universal/libri-tts/fullband-melgan
>  #
>  # If you upgrade from an old version you may have to delete old models from ~/.local/share/tts
> -# Also note that your tts version might not support all available models so check:
> -#   https://github.com/coqui-ai/TTS/releases/tag/v0.1.2

The release notes don't contain model hints anymore.
