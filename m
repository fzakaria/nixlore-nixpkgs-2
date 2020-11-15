From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: init at unstable-2020-06-17
Date: Sun, 15 Nov 2020 02:59:21 +0000
Message-ID: <103851.rc523675036@nixpkgs.nixlore.dev>
In-Reply-To: <103851.patch.c84ad307e66e@nixpkgs.nixlore.dev>
References: <103851@nixpkgs.nixlore.dev> <103851.patch.c84ad307e66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103851#discussion_r523675036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +#
> +# Start like this:
> +#   cd /tmp/tts
> +#   tts-server \
> +#     --vocoder_config /tmp/tts/vocoder/config.json \
> +#     --vocoder_checkpoint /tmp/tts/vocoder/checkpoint_1450000.pth.tar \
> +#     --tts_config /tmp/tts/config.json \
> +#     --tts_checkpoint /tmp/tts/checkpoint_130000.pth.tar

```suggestion
#     --vocoder_config ./vocoder/config.json \
#     --vocoder_checkpoint ./vocoder/checkpoint_1450000.pth.tar \
#     --tts_config ./config.json \
#     --tts_checkpoint ./checkpoint_130000.pth.tar
```
