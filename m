From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-ctranslate2: init at 0.2.7
Date: Mon, 03 Jul 2023 07:47:55 +0000
Message-ID: <240833.rc1250418414@nixpkgs.nixlore.dev>
In-Reply-To: <240833.patch.7662a2bb6b85@nixpkgs.nixlore.dev>
References: <240833@nixpkgs.nixlore.dev> <240833.patch.7662a2bb6b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240833#discussion_r1250418414
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/whisper-ctranslate2/default.nix b/pkgs/tools/audio/whisper-ctranslate2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    numpy
> +    faster-whisper
> +    ctranslate2
> +    tqdm
> +    sounddevice
> +    tqdm

```suggestion
```
