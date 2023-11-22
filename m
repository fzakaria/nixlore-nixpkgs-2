From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 22 Nov 2023 22:52:37 +0000
Message-ID: <259068.rc1402779387@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1402489570@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1402489570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1402779387
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -31,27 +34,42 @@ buildPythonPackage rec {
> [...]
> +    name = "ffmpeg";
> +    paths = [
> +      ffmpeg-full.bin
> +      ffmpeg-full.dev
> +      ffmpeg-full.lib
> +    ];
> +  };
> +

Not sure I get what you want me to do.
I added it to a `let` binding at the top of the derivation, but I don't see how it changes anything.
