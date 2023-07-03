From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-ctranslate2: init at 0.2.7
Date: Mon, 03 Jul 2023 07:48:41 +0000
Message-ID: <240833.rc1250419345@nixpkgs.nixlore.dev>
In-Reply-To: <240833.patch.7662a2bb6b85@nixpkgs.nixlore.dev>
References: <240833@nixpkgs.nixlore.dev> <240833.patch.7662a2bb6b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240833#discussion_r1250419345
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/whisper-ctranslate2/default.nix b/pkgs/tools/audio/whisper-ctranslate2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Whisper command line client compatible with original OpenAI client based on CTranslate2";
> +    homepage = "https://github.com/Softcatala/whisper-ctranslate2";
> +    changelog = "https://github.com/Softcatala/whisper-ctranslate2/releases/tag/${version}";
> +    license = licenses.asl20;

```suggestion
    license = licenses.mit;
```
It looks like MIT License.
https://github.com/Softcatala/whisper-ctranslate2/blob/f24872f7885451aba982c5d42616aa0386e1884a/LICENSE#L1
