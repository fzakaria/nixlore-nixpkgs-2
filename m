From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-ctranslate2: init at 0.2.7
Date: Tue, 04 Jul 2023 14:41:00 +0000
Message-ID: <240833.rc1252118207@nixpkgs.nixlore.dev>
In-Reply-To: <240833.rc1252078899@nixpkgs.nixlore.dev>
References: <240833@nixpkgs.nixlore.dev> <240833.rc1252078899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240833#discussion_r1252118207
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

Thanks for telling me why.
> What i personally dont like is that you cant tell at a glance what is being used where.

I agree with this.
