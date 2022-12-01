From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Thu, 01 Dec 2022 14:27:09 +0000
Message-ID: <186917.rc1037174187@nixpkgs.nixlore.dev>
In-Reply-To: <186917.rc946768832@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.rc946768832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r1037174187
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/vosk/kaldi.nix b/pkgs/tools/audio/vosk/kaldi.nix
> @@ -0,0 +1,125 @@
> [...]
> +    openfst = openfst';
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/alphacep/kaldi/tree/vosk";
> +    description = "Kaldi fork for the Vosk offline speech recognition API";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;

Yes, so if I do `nix repl` and try to get the maintainer, I can find you :P
