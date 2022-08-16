From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 14:30:44 +0000
Message-ID: <186917.rc946854570@nixpkgs.nixlore.dev>
In-Reply-To: <186917.rc946773551@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.rc946773551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946854570
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs = [
> +    requests
> +    srt
> +    tqdm
> +    websockets
> +  ];
> +
> +  doCheck = false; # no tests

The derivation already has a pythonImportsCheck.
