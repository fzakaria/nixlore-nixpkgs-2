From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: init at unstable-2020-06-17
Date: Sun, 15 Nov 2020 02:35:28 +0000
Message-ID: <103851.rc523656448@nixpkgs.nixlore.dev>
In-Reply-To: <103851.patch.c84ad307e66e@nixpkgs.nixlore.dev>
References: <103851@nixpkgs.nixlore.dev> <103851.patch.c84ad307e66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103851#discussion_r523656448
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +#   https://drive.google.com/drive/folders/1XeRT0q4zm5gjERJqwmX5w84pMrD00cKD
> +#
> +# Start like this:
> +#   tts-server \
> +#     --vocoder_config /tmp/tts/vocoder/config.json \
> +#     --vocoder_checkpoint /tmp/tts/vocoder/checkpoint_1450000.pth.tar \
> +#     --tts_config /tmp/tts/config.json \
> +#     --tts_checkpoint /tmp/tts/checkpoint_130000.pth.tar

The default configuration contains also a `scale.py` which is read from the current directory. So `cd /tmp/tts` is required for this example to work.
