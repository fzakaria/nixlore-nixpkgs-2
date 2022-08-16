From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 14:35:20 +0000
Message-ID: <186917.rc946860444@nixpkgs.nixlore.dev>
In-Reply-To: <186917.rc946768832@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.rc946768832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946860444
X-GitHub-Login: sbruder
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

Does it also need to be set for derivations that are not called in `all-packages.nix`?
