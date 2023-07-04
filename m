From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-ctranslate2: init at 0.2.7
Date: Tue, 04 Jul 2023 14:17:37 +0000
Message-ID: <240833.rc1252088786@nixpkgs.nixlore.dev>
In-Reply-To: <240833.rc1252078899@nixpkgs.nixlore.dev>
References: <240833@nixpkgs.nixlore.dev> <240833.rc1252078899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240833#discussion_r1252088786
X-GitHub-Login: happysalada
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

Thanks for taking the time to mention it.
Im actually against rec, some people mention it as an anti pattern, some people love it. What i personally dont like is that you cant tell at a glance what is being used where. Using let in is slightly more verbose, but personally i find it clearer.
