From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-ctranslate2: init at 0.2.7
Date: Tue, 04 Jul 2023 14:08:30 +0000
Message-ID: <240833.rc1252078899@nixpkgs.nixlore.dev>
In-Reply-To: <240833.patch.7662a2bb6b85@nixpkgs.nixlore.dev>
References: <240833@nixpkgs.nixlore.dev> <240833.patch.7662a2bb6b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240833#discussion_r1252078899
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/whisper-ctranslate2/default.nix b/pkgs/tools/audio/whisper-ctranslate2/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, python3
> +}:
> +let
> +  pname = "whisper-ctranslate2";
> +  version = "0.2.7";
> +in
> +python3.pkgs.buildPythonApplication {
> +  inherit pname version;

```suggestion

python3.pkgs.buildPythonApplication rec {
  pname = "whisper-ctranslate2";
  version = "0.2.7";
```
I often see this pointed out, but I don't think it needs to be changed necessarily.
