From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 13:24:04 +0000
Message-ID: <186917.rc946773551@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.d7612c2eac2d@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.d7612c2eac2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946773551
X-GitHub-Login: SuperSandro2000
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

Then we must at least add a pythonImportsCheck
