From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Fri, 16 Sep 2022 12:04:59 +0000
Message-ID: <186917.rc972952502@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.d7612c2eac2d@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.d7612c2eac2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r972952502
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    requests
> +    srt
> +    tqdm
> +    websockets
> +  ];

How does it work [without cffi](https://github.com/alphacep/vosk-api/blob/32aa980069495b88aa79d192d1ef42ad88d0ec73/python/setup.py#L74)? I had to include it when I packaged vosk-python for https://github.com/NixOS/nixpkgs/pull/185148.
